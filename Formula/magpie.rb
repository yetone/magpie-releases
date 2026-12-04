class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5615/magpie-cli-darwin-arm64"
      sha256 "649a98596ea3b17815c5f9336a4fdef63e1b4211c78f9d2fcd6c9cab8683d776"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5615/magpie-cli-darwin-amd64"
      sha256 "3e7ee21b78b0262603b08c6e7aef6e51cb21a1d56b1ddcc76235a03c2feb754d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5615/magpie-cli-linux-arm64"
      sha256 "2630843422f714bdb1485f07eb3d726a0d0787dc21f3f4cf4cb1c42fc6468ab5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5615/magpie-cli-linux-amd64"
      sha256 "8e231bbe0ba81372af9e78cb4b06a61e97ccfd6da201f49e8050ae8b2eb1f247"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
