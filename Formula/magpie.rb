class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7982/magpie-cli-darwin-arm64"
      sha256 "62e9cebd1f73fcde5ccf080fab753ad409b4e111f5604b05fe45c3eba5cb0528"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7982/magpie-cli-darwin-amd64"
      sha256 "2bdd01815090cfecb9426b37aefbe53da27d09964e28a8520f2757b85dd6afae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7982/magpie-cli-linux-arm64"
      sha256 "1f2cb0eafb5d8db71e99d15bd6ec4a4ca6e7bc91a27e8a9848161ef2c41a3e3a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7982/magpie-cli-linux-amd64"
      sha256 "10214b9a63460a2b8c90591b1a6c73832039eaa6319410eb2639eb672e0a8042"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
