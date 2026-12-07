class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5892/magpie-cli-darwin-arm64"
      sha256 "2c3594733beba0499e97c2452e36238205ce182f79886990d6fa06e31cecc887"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5892/magpie-cli-darwin-amd64"
      sha256 "4e32157cca72790dbd65d2163c4ac43ec2c2d0fa6682d74c3b4495c09bb80e2b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5892/magpie-cli-linux-arm64"
      sha256 "c2fae5ea11d2066c300aabfafe6d3bbc82eaacf2670f4074d6f78b14f36b30ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5892/magpie-cli-linux-amd64"
      sha256 "fc6c35f1fe7ae8edf8cc7907c736ab48f692327f2e006f6db5155a80ab637480"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
