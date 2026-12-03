class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5494/magpie-cli-darwin-arm64"
      sha256 "992f5c2740bd051c975972508b9a58059f42fd9f86f56b8e85de9bcbacc0e6df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5494/magpie-cli-darwin-amd64"
      sha256 "bbe43dfdb89b48e1a3e47599ca15864d66259ef7940ca6dec1ecb30c9f77d55c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5494/magpie-cli-linux-arm64"
      sha256 "3be68ccd3da2d597ee88e150e428fe3d12d596826cbfd1162c4ac9a7589b5766"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5494/magpie-cli-linux-amd64"
      sha256 "a580b8e98fdd1a026572fe1a994ac2f09ae32013f2ade3c12f793a597a917dc3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
