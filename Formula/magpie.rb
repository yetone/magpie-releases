class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5630/magpie-cli-darwin-arm64"
      sha256 "411cfcebf1333af8c1c4d35fe0dd6a5fcdf0e0ec75fbcb284cf619f632122e60"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5630/magpie-cli-darwin-amd64"
      sha256 "ea6fcceef173966cc0f0aadc030e2ee0a9b69feefd1f3338a62a994762018690"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5630/magpie-cli-linux-arm64"
      sha256 "2edff86c8b354687c7f0e47943a6b8b881099f5d9d0dbd985408090e87b50088"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5630/magpie-cli-linux-amd64"
      sha256 "2cd040c3e5518fc6041da4c80c2836b39c62bbe23cba8988e90ef3f305b53377"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
