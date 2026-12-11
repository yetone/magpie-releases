class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6240/magpie-cli-darwin-arm64"
      sha256 "7abd79c3e1f6d4cf56c4ffbbee96317b6b7219f108515468071557d5c37da76e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6240/magpie-cli-darwin-amd64"
      sha256 "445c6612ebe39c598dbd35d75ef3fda16a77740764cdbd59481574eb0507b672"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6240/magpie-cli-linux-arm64"
      sha256 "e2be25677a6a91bf4e4ee58c6c23a6f483bc093e101d02a95e203dc08aa6859f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6240/magpie-cli-linux-amd64"
      sha256 "330ef80e11b48a322383faa97e07af0c0ddaf1ab2071f47f70a7856263051622"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
