class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6554/magpie-cli-darwin-arm64"
      sha256 "696a8ebe8e57352e23e83c8b9dc3ce495515b10a83abe56655485b37b9a5830a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6554/magpie-cli-darwin-amd64"
      sha256 "36de4b8de7b413eaa86ea7ff5fa5b9eb06c46c312b8ee7d0ca01a03bb6c19264"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6554/magpie-cli-linux-arm64"
      sha256 "58d14b782db85a23a3b97247d5183b59e3737aab04453ded6aef99b4652d9d0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6554/magpie-cli-linux-amd64"
      sha256 "5a9ba46b2e12777dc95cccbbe45f6caa9f6ddde9ed07ee0527dc40313bae4d21"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
