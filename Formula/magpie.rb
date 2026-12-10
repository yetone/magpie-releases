class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6104/magpie-cli-darwin-arm64"
      sha256 "0920b4603f95e7eaf12be2af94d2280476c9fb4dda0570f1dc08728072dfa444"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6104/magpie-cli-darwin-amd64"
      sha256 "ce92aa14bd0af970eecea1a1af296be657f4ffc4ebe0bb9efc2e214ad1073d3e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6104/magpie-cli-linux-arm64"
      sha256 "5fd27e2daca0bfb712b1d8b26e5a6d35c196480b7a29ec6bdefbaff939944db0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6104/magpie-cli-linux-amd64"
      sha256 "887e4dae1c2d36c3ac024273de53f172cb4a4040ba0ef586b7739e9713da0f0c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
