class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5768/magpie-cli-darwin-arm64"
      sha256 "e1617ab4c01edaa3b556286fdbf3ed43028b71357014087dbe5c0e3e8a80a7c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5768/magpie-cli-darwin-amd64"
      sha256 "95d046032a557ecf6d9e5a7d1465fba71cab25a92757469ac0b6fb79989e0fb1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5768/magpie-cli-linux-arm64"
      sha256 "34bfa65d4a0e391b537b63b7695b5f24a559e08e566bccd6139c7a04340e31b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5768/magpie-cli-linux-amd64"
      sha256 "6661a27c951e2111be4e5612615a43d1b53f9c7537d474c8c58a690019b92373"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
