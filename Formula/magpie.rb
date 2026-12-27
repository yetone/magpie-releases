class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7805/magpie-cli-darwin-arm64"
      sha256 "8a6ac50652730be7930535f1b849ef4574505c34534483f059e942ee81d6f6b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7805/magpie-cli-darwin-amd64"
      sha256 "efda5ea94473e14f9d56f1619fab35d54b12b761b87c24bb6427f0cc97d5fe17"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7805/magpie-cli-linux-arm64"
      sha256 "e61e31866599b47f64cb998189451042aad2449fe4816df6bcd622f97c2f59a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7805/magpie-cli-linux-amd64"
      sha256 "19de450c9df403a615a9dca7f040b7c2de63c6f514d639b9e1ac251546239ecc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
