class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7374/magpie-cli-darwin-arm64"
      sha256 "283e9f47dc0337014b17610f9ed9fdaf09bce05684d6154c753aeaaab43fdb01"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7374/magpie-cli-darwin-amd64"
      sha256 "ad8a5cc3e70cc641aca1248b3d90c1bb15810263630c1d68d6d442c315d157b9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7374/magpie-cli-linux-arm64"
      sha256 "584bca7ce91bb53e425f0cb4d7307c4feb3e6ae20c17ecc4c73dd5e8e54bb987"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7374/magpie-cli-linux-amd64"
      sha256 "1c2d82fc5354d90b4e953f053841630ddc589614bf6ae37b14c37516c34d3ab9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
