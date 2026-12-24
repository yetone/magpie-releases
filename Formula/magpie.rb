class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7536/magpie-cli-darwin-arm64"
      sha256 "5e6efae8117581f0899b1d268634379bd36e4a20ab2fb216368d795a746c6e8b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7536/magpie-cli-darwin-amd64"
      sha256 "940e8d250523a9b9a7d408dbbc07493443718aede7bdbdc95d099b08c2fd4268"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7536/magpie-cli-linux-arm64"
      sha256 "de3689f5f6050d1e5476a150e8cc94fb1952aedb5be3e162f7e878a397a499a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7536/magpie-cli-linux-amd64"
      sha256 "e6e2903cda55303c986f2b5319a5a3ee17897df3e624cc27259077ee46d9b371"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
