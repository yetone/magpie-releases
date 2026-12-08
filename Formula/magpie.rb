class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5946/magpie-cli-darwin-arm64"
      sha256 "3179ec0b362913416a7ce4dc4cf8d661af9667ca6218e4139bc88cc6ea3ed396"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5946/magpie-cli-darwin-amd64"
      sha256 "3cc12235ef1f24eef5cc393e6b2371162607053c6bed6ff64566d0585248d21e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5946/magpie-cli-linux-arm64"
      sha256 "1013e8c3a44c3e406d7138a27cef570bc366fbb248e8d732ab573a5f3794f832"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5946/magpie-cli-linux-amd64"
      sha256 "c3deba4666033f06affcb218a38d9f40082e7b93bcdd8281fbefa9b3c6772771"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
