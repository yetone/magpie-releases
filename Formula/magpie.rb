class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5065/magpie-cli-darwin-arm64"
      sha256 "a443d51c7b32652759a8191478cfeaf5b6490d2081a31cfc977566229afbe78e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5065/magpie-cli-darwin-amd64"
      sha256 "d01c7c6619f05d3e76d95a11e19dd6173aefc7f35faca8f9d5d59c67358bcf22"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5065/magpie-cli-linux-arm64"
      sha256 "a4990b368b6ffecffef3cd4c6634cb3150f712ae78aca4085c28bc16ea5e5967"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5065/magpie-cli-linux-amd64"
      sha256 "1f6bef51b5e8e65d5adf7242e81e1abafbe2b8809c07341e5a6fdc56b634824a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
