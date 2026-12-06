class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5820/magpie-cli-darwin-arm64"
      sha256 "bbe1b45045c8bec3102c63c8fe726d1ad3b493fce9d3994f664d9cf487c84a2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5820/magpie-cli-darwin-amd64"
      sha256 "4c081ec96bf16f78333af42681d02ae8c01ae4a9a0badfa0fcff429f550f8715"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5820/magpie-cli-linux-arm64"
      sha256 "35a91979756aa4793f628bb97ba807c75b4faab9ab1daec67dccc2c10f573151"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5820/magpie-cli-linux-amd64"
      sha256 "18b1596e1c0dc58a0c372e375624ff9fcec7d3315ab773720432d1ec90ab5e12"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
