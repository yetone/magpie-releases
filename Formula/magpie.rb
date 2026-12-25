class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7545/magpie-cli-darwin-arm64"
      sha256 "4c4cba8751903283d42b77508b193f1236449aa1b9d5a4b0a8b06ff593cbfee5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7545/magpie-cli-darwin-amd64"
      sha256 "6866961caddd837a9deadbf5a5cb1e4a16397136169394771c71473d896751db"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7545/magpie-cli-linux-arm64"
      sha256 "687b9b949f5279507fab404afb3ba6d2df66160f85a685cf689544c589cdfc1f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7545/magpie-cli-linux-amd64"
      sha256 "34016fccaf09353c86f14e2a4a25a228a98b5052991a0c657f784c83275dcb4d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
