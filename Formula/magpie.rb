class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7073/magpie-cli-darwin-arm64"
      sha256 "94d73c9223e41187969a7dc2c4de493c7ff0fa7208e36cb162f95ee1b506a0d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7073/magpie-cli-darwin-amd64"
      sha256 "88562d8a1bd9913e7cddad4b1dbc2c0e91c7bee8af4e3688ffe23076887f7412"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7073/magpie-cli-linux-arm64"
      sha256 "97df930fe6957477512edcc00079db8892296a80d7bbe6821ca6df7dcb8d2480"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7073/magpie-cli-linux-amd64"
      sha256 "fad0d98ee40882a027deea98aa2676b132b3e98792243c0aa594fd0476e6a8ba"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
