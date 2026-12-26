class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7753/magpie-cli-darwin-arm64"
      sha256 "d9958ddd08773c9b180cc9e146ef7c5f948cd035b5b10a9d4669495356242aab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7753/magpie-cli-darwin-amd64"
      sha256 "c51b0ed7b29fb0be111b7d50ab03a292584e6145931a33d9e5930982e215efcc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7753/magpie-cli-linux-arm64"
      sha256 "13b8b1d549e88d81e930ea5884ccebdec7844139c3f173b5f7f9ba9251d855c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7753/magpie-cli-linux-amd64"
      sha256 "dc71f7b8d5c88bbf7e7a605725b10f5a866e1d666c365b8b48781e3f254fc190"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
