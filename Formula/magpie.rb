class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7887/magpie-cli-darwin-arm64"
      sha256 "f3725327a828f0bdcbc87c1c81b417139d19dea8d5a3ba6c851216c3fe5ab8aa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7887/magpie-cli-darwin-amd64"
      sha256 "a319c614a5de685bd564d734b1a7bcfeef2e3db751594f6bd91315c49ae54e32"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7887/magpie-cli-linux-arm64"
      sha256 "fd74ff04291d64edd554537aec898a8f1c6c4ab4e8c4005b2ff594cbe0efd5c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7887/magpie-cli-linux-amd64"
      sha256 "a9c65f20fe319a27111d82595bbf30136405202e3ef3bba8e90c7e7c96221c09"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
