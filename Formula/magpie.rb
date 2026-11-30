class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5200/magpie-cli-darwin-arm64"
      sha256 "0d69e1b695288f69e2f83c357cb0934fd3663960dac32e132f5f491084d6eeca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5200/magpie-cli-darwin-amd64"
      sha256 "03104a32be0f0d315b2082e7972faa72e1592914a7d902a972d3b9ed436a0e55"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5200/magpie-cli-linux-arm64"
      sha256 "19f8494f8c7cd11579fabfddc5e6e4eef4e7f65edebf4dbb8906776f80de6b55"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5200/magpie-cli-linux-amd64"
      sha256 "bc92e3ae5142af7918b9ebb49435198cae48c0eea996839df15ead91f42e0fe6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
