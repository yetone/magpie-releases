class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5393/magpie-cli-darwin-arm64"
      sha256 "fd59426b3d329b42bfcfd9fc29620b44501c0571d6dc61c7c6b2b06822383e97"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5393/magpie-cli-darwin-amd64"
      sha256 "04d0d544d74f213b6b83ee32055743380013ad473751f6b4a90590b5633a044d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5393/magpie-cli-linux-arm64"
      sha256 "39c8222f571e442189a401f129c983a09d4034d4dcee8c17af5aec6d3bb27853"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5393/magpie-cli-linux-amd64"
      sha256 "dad524d646c4d87a775a00f2168fe148f0fde1ef5bfdd3de73de578f44a97cd2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
