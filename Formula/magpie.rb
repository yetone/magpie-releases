class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5749/magpie-cli-darwin-arm64"
      sha256 "219265c6c6c9316ec82fdfc9788c5e185698893554c975f6db61432c15c4a26d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5749/magpie-cli-darwin-amd64"
      sha256 "82413e395cece7aa7b3177e26339366c6a639df673097f46320aec9daab54bf4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5749/magpie-cli-linux-arm64"
      sha256 "f675b6a9cc6795f3e4d6048fc88d3ddd477270851cc2afac3a34fcdd2f7bb6d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5749/magpie-cli-linux-amd64"
      sha256 "692d197730e85f92fac8a8d8abaec6f730eac0420d274561b7dad2c5adb88145"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
