class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7029/magpie-cli-darwin-arm64"
      sha256 "5d4397495b743a0f8cc35be7b0ecefa775304b6963397d90e9dfd8db406ebd36"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7029/magpie-cli-darwin-amd64"
      sha256 "880afc76a555c9d1463370fd6ad3908468d7478f3de2a1256c94413fd792c729"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7029/magpie-cli-linux-arm64"
      sha256 "50c9d3360356a37f27a2afc478dadec9f151ac314ee61bce87f82fe9a276ee77"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7029/magpie-cli-linux-amd64"
      sha256 "beffa62cf0b1e0f14ce4a9c95b3358431b744caaf663848bf977bbcbd02b8ddc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
