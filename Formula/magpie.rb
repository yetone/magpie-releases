class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7474/magpie-cli-darwin-arm64"
      sha256 "900c06ad24db3c5fabd48cfe126261d662b284ecd1a98283d86e47bef116156b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7474/magpie-cli-darwin-amd64"
      sha256 "4c7f0593e18db840d3839c20c0937ed13475f6ecfea135497b20d7545d65e836"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7474/magpie-cli-linux-arm64"
      sha256 "ad9d84046b83d6d3b0c79649bf1ab7197a3ed98a74dd23b9a04de37207d9e601"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7474/magpie-cli-linux-amd64"
      sha256 "235bf8721a5cd1ad2b132eea087614cfcd825940b55de5e516cd71a6e34990dc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
