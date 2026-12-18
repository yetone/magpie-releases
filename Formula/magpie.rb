class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6654/magpie-cli-darwin-arm64"
      sha256 "b8d5d8a642c47dfa2bc156d40f14e5089e0455d742868fd776f06d1b753c55fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6654/magpie-cli-darwin-amd64"
      sha256 "e0c4efb31ba98d90dc9cc0c3de68efcc48a1c9cae8a068917b907da013635c17"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6654/magpie-cli-linux-arm64"
      sha256 "8a7ed62951b307fc69e1f5b8bd32a5401fda427b08cbd7b13363af09c932fb86"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6654/magpie-cli-linux-amd64"
      sha256 "f0ae9ea92a0a691a0e950dbc99dc18749589d6239d1ab50ad796c5ff58f16be5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
