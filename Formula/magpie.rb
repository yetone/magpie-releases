class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8195/magpie-cli-darwin-arm64"
      sha256 "f1b1fe8eeebd0aea4b16a0299aab1c3e3d878d2444b6c2e6233398ac11ed7a4e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8195/magpie-cli-darwin-amd64"
      sha256 "7534c00cb713807bd52c364ec134f6f61ac2263f7f731c473257ac20a2b17411"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8195/magpie-cli-linux-arm64"
      sha256 "453f15412b0ee7e9b69ed5a84504ae83ab66fce85c55408b4323440fe93e00e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8195/magpie-cli-linux-amd64"
      sha256 "76dc2aa4d0d277b001f31dd2ec3e08843ba6fb7f18dcb9969a6c72ce670e654a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
