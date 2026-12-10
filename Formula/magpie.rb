class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6090/magpie-cli-darwin-arm64"
      sha256 "d398ffed3c99acd5c9848658b683da3aebad595bd461dc2bf1a1a13f63cc6d22"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6090/magpie-cli-darwin-amd64"
      sha256 "36700ef0e7199f0cfa3e22c8f81a87c4e2e5ccc348bc0a3e34737009b9617cb9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6090/magpie-cli-linux-arm64"
      sha256 "e38ed966e97479fcfb1457a3011b6159a2f8761091e67603664c7f1a8ba5aabc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6090/magpie-cli-linux-amd64"
      sha256 "b39fe018e826e8265feda396a63408231ed12dd9150c4d5ec10de3d18b9fa65f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
