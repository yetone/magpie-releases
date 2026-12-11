class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6230/magpie-cli-darwin-arm64"
      sha256 "9a4547f589c44a9bb3a23a5f8432f1e642e48ce3d0af0223f88395b75d9af6ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6230/magpie-cli-darwin-amd64"
      sha256 "b1e3e3023edfdb433926e68ba9d779b8f33f37700cd0e8db1f4dd49f1ea2994f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6230/magpie-cli-linux-arm64"
      sha256 "47cceef21470e9a49114a8e926aa93e27452356450c48de2116a3fb4547eb903"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6230/magpie-cli-linux-amd64"
      sha256 "9af85cd66cf00adaf67eaa0f28fd6c962ee4b984022352b6888b1819807154e6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
