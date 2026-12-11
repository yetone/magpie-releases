class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6203/magpie-cli-darwin-arm64"
      sha256 "b059ffb64cc10add5d79f6f0042f35f1f913b762d63fc11c50c8586b616ae40b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6203/magpie-cli-darwin-amd64"
      sha256 "454ad2ae6186017a5fef1f0d8b03237c8913c2880d30f54853203179240cced0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6203/magpie-cli-linux-arm64"
      sha256 "df8a4b61482252f6e681e62c01dfb9b504d32ff3fe77f0d5a35d74d04d367fcc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6203/magpie-cli-linux-amd64"
      sha256 "5d02f8b93f3fd290860bb770fc8e0773edf5ad77b051141a51669702d0148231"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
