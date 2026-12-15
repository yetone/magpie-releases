class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6601/magpie-cli-darwin-arm64"
      sha256 "0d8e47fc04df4f90c3be7d9b9b5afca2ba49909c92b71c5a500ada83e4249894"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6601/magpie-cli-darwin-amd64"
      sha256 "bf1f199bb833e97f909e2ca622194e1e0c3ad397bdad1c7f8e776ae57900252d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6601/magpie-cli-linux-arm64"
      sha256 "68a0c13db4bed026697ecba8914bcbffa7692d8bdfa1bc659991a25bc8384a19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6601/magpie-cli-linux-amd64"
      sha256 "8a78c0b060b5cdb2e7fdd3de5513e22c18423d86371e9acb89439996cc29ae52"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
