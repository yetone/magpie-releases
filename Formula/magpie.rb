class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6521/magpie-cli-darwin-arm64"
      sha256 "b06e154a23795c61353c901a00f50eed36ba3172485ab430c8609b4fbee0da40"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6521/magpie-cli-darwin-amd64"
      sha256 "f29ae1a8aba509810e1abc9b75e37cff9b1fb7ca90a7a6d34d9edef39ea31c24"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6521/magpie-cli-linux-arm64"
      sha256 "6ee8982df364d700c7b29798f829cc35eeae5b08a61c1d38fcc7fe022f035342"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6521/magpie-cli-linux-amd64"
      sha256 "5ea012fcb624cc4622fe28d23620b9f0371a85c489d85730027fc4eae8b750b9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
