class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5360/magpie-cli-darwin-arm64"
      sha256 "2bd47442201877a0e071b4ee9e87ad38f98310c7950aa9b3f8c064a68a803505"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5360/magpie-cli-darwin-amd64"
      sha256 "85785b7c2877ff02dbbdb92a9b89ec11b88c4237c8d7a6eaeee94f8849965272"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5360/magpie-cli-linux-arm64"
      sha256 "95605475db7bbc6f138b11b14c24b7026ce566e4785192dbdd0f54c661f19f6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5360/magpie-cli-linux-amd64"
      sha256 "70f61c455573f38249d282cf75e4e1fb3a9470ef5fd8f3bfdca9378d5d6d8907"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
