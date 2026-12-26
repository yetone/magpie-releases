class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7775/magpie-cli-darwin-arm64"
      sha256 "4641fff60fba36b0d4c7624f7622a492c66f8fe42ec251a678aa0b6e11ce10a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7775/magpie-cli-darwin-amd64"
      sha256 "1858f9723c35294a8a4b4a93cd34c9b0e9382f99a6a982cc44ccfc88d1652e53"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7775/magpie-cli-linux-arm64"
      sha256 "13f5d132a7a3c7395f1a38cd46b8a4f49cf3bd768f4d9197263b00be13c8886d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7775/magpie-cli-linux-amd64"
      sha256 "1a7923953f11f7401e63c9bfdab325879e159398012590cf419eddbacc8bbf14"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
