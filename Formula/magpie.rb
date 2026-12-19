class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6722/magpie-cli-darwin-arm64"
      sha256 "8bb9c9b98edd1d1d55efd6bbf978ef31dc46d9dbed9a6bb446e8ec98c16497a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6722/magpie-cli-darwin-amd64"
      sha256 "7af81c87d0c464b71583f0b5061f318f79cebc87fc905097544499366bcd55fe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6722/magpie-cli-linux-arm64"
      sha256 "f5e3744aae1e7a7494502e02bf47530bdda698585ba451b5b3a3a0652c302298"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6722/magpie-cli-linux-amd64"
      sha256 "4042e99548806c7642e87841555f11353cc3bc5f01bb91b7a6b87da04f68323f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
