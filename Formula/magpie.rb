class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6620/magpie-cli-darwin-arm64"
      sha256 "c0522eb01777f28567e694903620f6b3a7e4f91bb59ec7dd436ecb231f951f19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6620/magpie-cli-darwin-amd64"
      sha256 "b672696457c2989aaa8211959a01a622034c2b1749cc554c2a816197448499c3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6620/magpie-cli-linux-arm64"
      sha256 "da34d50e4501323d3ca61a341f7a4d279920ae49ad7a356ff58efa3e3c006167"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6620/magpie-cli-linux-amd64"
      sha256 "340778a79f2037bdd537801d0dbfc1caf802af2215149f854ed3705ee21d29b0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
