class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7415/magpie-cli-darwin-arm64"
      sha256 "b5ec3c3ff25f1c43c33918c6b4e6dee998ac6f03a89a7c5c60207a13492ff1a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7415/magpie-cli-darwin-amd64"
      sha256 "f896866a6300d9693a52f38b1f28a083a757c9bb2c8787bb5901d3599c15dcdb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7415/magpie-cli-linux-arm64"
      sha256 "27a1b48191379f7a231627cff4ffa87b55bac6b1affa3af44e7dfedbffe87a70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7415/magpie-cli-linux-amd64"
      sha256 "f7a4aee8c14ebbd665b6840af2bbf689ce05b901a2b70ed1e654b45f4a73534e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
