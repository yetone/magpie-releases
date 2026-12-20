#!/usr/bin/env bash
# Checks scripts/notes.sh against a fake DeepSeek on 127.0.0.1, in a
# throwaway git repo: nothing reaches the network.
#
#   scripts/notes-test.sh
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
NOTES="$ROOT/scripts/notes.sh"
T=$(mktemp -d)
trap 'rc=$?; { kill "$SRV" && wait "$SRV"; } 2>/dev/null || true; rm -rf "$T"; exit $rc' EXIT
fail() { echo "FAIL: $*" >&2; exit 1; }

# the fake: answers by $T/mode (ok, balance), writes each prompt to $T/asked
cat > "$T/fake.py" <<'EOF'
import http.server, json, os, sys
d = sys.argv[1]
class H(http.server.BaseHTTPRequestHandler):
    def log_message(self, *a): pass
    def do_POST(self):
        body = json.loads(self.rfile.read(int(self.headers["Content-Length"])))
        prompt = body["messages"][0]["content"]
        with open(os.path.join(d, "asked"), "a") as f: f.write(prompt + "\n\x1e\n")
        mode = open(os.path.join(d, "mode")).read().strip()
        if mode == "balance":
            code, out = 402, {"error": {"message": "Insufficient Balance", "type": "insufficient_balance_error"}}
        elif prompt.startswith("ENTRIES"):
            code, out = 200, {"choices": [{"message": {"content": "not json" if mode == "junk" else '{"entries": [1]}'}}]}
        elif prompt.startswith("ZH ENTRIES"):
            code, out = 200, {"choices": [{"message": {"content": "nope" if mode == "zjunk" else '["1"]'}}]}
        elif prompt.startswith("Translate"):
            code, out = 200, {"choices": [{"message": {"content": "## 错误修复\n- 中文说明"}}]}
        else:
            code, out = 200, {"choices": [{"message": {"content": "## Bug Fixes\n- A user-facing note"}}]}
        b = json.dumps(out).encode()
        self.send_response(code); self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(b))); self.end_headers(); self.wfile.write(b)
s = http.server.HTTPServer(("127.0.0.1", 0), H)
open(os.path.join(d, "port"), "w").write(str(s.server_port))
s.serve_forever()
EOF
python3 -I "$T/fake.py" "$T" & SRV=$!
for _ in $(seq 50); do [ -s "$T/port" ] && break; sleep 0.1; done
[ -s "$T/port" ] || fail "the fake never listened"
export DEEPSEEK_URL="http://127.0.0.1:$(cat "$T/port")/chat/completions"
export DEEPSEEK_API_KEY=test-key

# a repo: v0.1.1, two commits (one urgent), v0.1.2, v0.1.3 on the same commit
R="$T/repo"; git init -q "$R"; cd "$R"
git config user.name t; git config user.email t@example.com
git commit -q --allow-empty -m "first"; git tag v0.1.1
git commit -q --allow-empty -m "gateway: a fix users see"
git commit -q --allow-empty -m "gui: another fix" -m "Urgent: requests failed"
git tag v0.1.2; git tag v0.1.3
git commit -q --allow-empty -m "after the tag"

run() { rm -rf "$T/out"; "$NOTES" "$@" "$T/out" > "$T/log" 2>&1 || fail "notes.sh exited $? ($*)"; }

# 1. DeepSeek writes both parts
echo ok > "$T/mode"; : > "$T/asked"
run v0.1.2 v0.1.2
grep -qx en "$T/out/llm" && grep -qx zh "$T/out/llm" || fail "llm: $(cat "$T/out/llm")"
grep -qF '<!-- lang:zh -->' "$T/out/changelog.md" || fail "no Chinese part"
grep -qF -- '- 中文说明' "$T/out/changelog.md" || fail "no Chinese text"
grep -qF -- '- A user-facing note' "$T/out/changelog-en.md" || fail "no English text"
! grep -qF 'lang:zh' "$T/out/changelog-en.md" || fail "the English part has the Chinese"
[ "$(grep -c '^\*\*Urgent release:\*\* requests failed$' "$T/out/changelog.md")" = 2 ] || fail "urgent line not in both parts"
grep -qF 'gateway: a fix users see' "$T/asked" || fail "the commits weren't asked about"
! grep -qF 'after the tag' "$T/asked" || fail "a commit after <end> was asked about"
! grep -qF 'first' "$T/asked" || fail "a commit before the tag before was asked about"

# 2. a spent balance: the commit list, no Chinese, said, exit 0
echo balance > "$T/mode"
run v0.1.2 v0.1.2
[ ! -s "$T/out/llm" ] || fail "llm after a refusal: $(cat "$T/out/llm")"
! grep -qF 'lang:zh' "$T/out/changelog.md" || fail "a Chinese part after a refusal"
grep -qF -- '- gateway: a fix users see' "$T/out/changelog.md" || fail "no commit list"
grep -q 'warning::DeepSeek wrote no changelog: .*insufficient_balance' "$T/log" || fail "the refusal wasn't said"
grep -q 'warning::DeepSeek wrote no Chinese notes' "$T/log" || fail "the Chinese refusal wasn't said"

# 3. DeepSeek can't be reached: the same, exit 0
DEEPSEEK_URL=http://127.0.0.1:9/ run v0.1.2 v0.1.2
[ ! -s "$T/out/llm" ] || fail "llm with no answer"
grep -qF '### Install' "$T/out/changelog.md" || fail "no body with no answer"

# 4. a tag on the commit of the one before: none, and nothing asked
echo ok > "$T/mode"; : > "$T/asked"
run v0.1.3 v0.1.3
grep -qx none "$T/out/llm" || fail "llm for an empty range: $(cat "$T/out/llm")"
! grep -q 'Commit messages' "$T/asked" || fail "a changelog was asked for no commits"

# 5. while building: HEAD is the end
run v0.1.2 HEAD
grep -qx en "$T/out/llm" || fail "HEAD as the end"

# 6. a magpie that groups its notes by area (site/notes-cli.mjs, here a
# stand-in that keeps to its exit codes): the entries asked for as JSON,
# the notes it renders, its Chinese under the same headings
mkdir -p site
cat > site/notes-cli.mjs <<'EOF2'
import { readFileSync, writeFileSync } from "node:fs";
const [cmd, a, b] = process.argv.slice(2);
const answer = () => readFileSync(0, "utf8");
if (cmd === "prompt") console.log("ENTRIES of " + a);
else if (cmd === "render") { const s = answer(); if (!s.startsWith("{")) process.exit(2); writeFileSync(b, s); console.log("## Bug Fixes\n### Routing\n- A grouped note"); }
else if (cmd === "zhprompt") console.log("ZH ENTRIES of " + readFileSync(a, "utf8"));
else if (cmd === "zhrender") { if (!answer().startsWith("[")) process.exit(2); console.log("## 错误修复\n### 路由\n- 分组说明"); }
else process.exit(1);
EOF2
echo ok > "$T/mode"; : > "$T/asked"
run v0.1.2 v0.1.2
grep -qx en "$T/out/llm" && grep -qx zh "$T/out/llm" || fail "grouped llm: $(cat "$T/out/llm")"
grep -qF 'ENTRIES of v0.1.1..v0.1.2' "$T/asked" || fail "the entries weren't asked for the range"
! grep -qF 'Commit messages' "$T/asked" || fail "the plain changelog was asked for as well"
grep -qF -- '### Routing' "$T/out/changelog-en.md" && grep -qF -- '- A grouped note' "$T/out/changelog-en.md" || fail "no grouped notes"
grep -qF -- '### 路由' "$T/out/changelog.md" && grep -qF -- '- 分组说明' "$T/out/changelog.md" || fail "no grouped Chinese"
grep -qF 'ZH ENTRIES of {"entries": [1]}' "$T/asked" || fail "the Chinese wasn't asked of the entries kept"
! grep -q '^Translate' "$T/asked" || fail "the notes were translated whole as well"
[ "$(grep -c '^\*\*Urgent release:\*\* requests failed$' "$T/out/changelog.md")" = 2 ] || fail "urgent line not in both grouped parts"

# 7. entries it can't read: the plain changelog asked for, and said
echo junk > "$T/mode"; : > "$T/asked"
run v0.1.2 v0.1.2
grep -qF 'Commit messages' "$T/asked" || fail "no plain changelog after unreadable entries"
grep -qF -- '- A user-facing note' "$T/out/changelog-en.md" || fail "not the plain changelog"
grep -q "warning::DeepSeek's entries couldn't be read" "$T/log" || fail "unreadable entries weren't said"
grep -qx zh "$T/out/llm" || fail "no Chinese after unreadable entries"

# 8. Chinese lines it can't read: the notes translated whole, headings kept
echo zjunk > "$T/mode"; : > "$T/asked"
run v0.1.2 v0.1.2
grep -qF -- '### Routing' "$T/out/changelog-en.md" || fail "zjunk: no grouped notes"
grep -qF 'Leave every line that starts with # exactly as written.' "$T/asked" || fail "the whole translation didn't keep the headings"
grep -qF -- '- 中文说明' "$T/out/changelog.md" || fail "no whole translation"

# 9. a refusal with the grouping: asked once, said, the commit list
echo balance > "$T/mode"; : > "$T/asked"
run v0.1.2 v0.1.2
[ ! -s "$T/out/llm" ] || fail "grouped llm after a refusal: $(cat "$T/out/llm")"
[ "$(grep -c '^ENTRIES of' "$T/asked")" = 1 ] && ! grep -qF 'Commit messages' "$T/asked" || fail "asked again after a refusal: $(grep -c . "$T/asked")"
grep -qF -- '- gateway: a fix users see' "$T/out/changelog.md" || fail "no commit list after a grouped refusal"
grep -q 'warning::DeepSeek wrote no changelog: .*insufficient_balance' "$T/log" || fail "the grouped refusal wasn't said"
grep -q 'warning::DeepSeek wrote no Chinese notes' "$T/log" || fail "the grouped Chinese refusal wasn't said"
! grep -q '^ZH ENTRIES' "$T/asked" || fail "Chinese entries asked with none"

echo "notes.sh: all checks pass"
