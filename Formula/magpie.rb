class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6800/magpie-cli-darwin-arm64"
      sha256 "aded49025c568a4c7b612bc2fbbcb0441e0b567ccdbfb6b7f84754fc8fd592dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6800/magpie-cli-darwin-amd64"
      sha256 "6d32507c1c0899d29f5d8f3178b11bb9fd3a2b1cbdda511163ffa9f4b16aa2d3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6800/magpie-cli-linux-arm64"
      sha256 "a18b46637ae22992fbb5b9a49e6350a34226c99c46ce42d1eeebc04cbd988520"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6800/magpie-cli-linux-amd64"
      sha256 "42eb4d6f464560cd0431fc4fd693d1df9c25579318a67f84015bbc545c5d66f3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
