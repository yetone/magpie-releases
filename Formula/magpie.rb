class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5797/magpie-cli-darwin-arm64"
      sha256 "e7594953d26d2ba38b1da3bdc7354dc0e4b2590531762cba5afee5fbf79f6f0d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5797/magpie-cli-darwin-amd64"
      sha256 "7a5d67d6376b5e5e35b52a8c81d76a8380903776e3d02fb6a8b343205b090b7d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5797/magpie-cli-linux-arm64"
      sha256 "4a9d73155389e91954d62a039f842e3ae6b59d8eee5c74a08da9d27f5735d12c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5797/magpie-cli-linux-amd64"
      sha256 "6cfc9ed2a7f71d55c43c4511cb715d1295f9b62b0fd17794b0254e70dfb87b10"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
