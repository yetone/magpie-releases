class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8032/magpie-cli-darwin-arm64"
      sha256 "95f74a620ef1b4aeb68fc5c7907947797ad5a26ee7aec469e8ebced47d92b2c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8032/magpie-cli-darwin-amd64"
      sha256 "f084f6fea7e7886faed859ad206a87a662b937eabe923dcfe3801389d39a6d75"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8032/magpie-cli-linux-arm64"
      sha256 "d987aefb94839d936acffae6bd802cada310a71b73f76d6a5bb2cf27c7066e7d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8032/magpie-cli-linux-amd64"
      sha256 "3b0be140d2379183a301f24bc8e5c709885715250230df668470c11f2987db4a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
