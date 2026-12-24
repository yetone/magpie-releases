class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7470/magpie-cli-darwin-arm64"
      sha256 "b47aefc7a64e522128983d03bcddff2a881f4b655f2878227af5f5ca8e8d0019"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7470/magpie-cli-darwin-amd64"
      sha256 "c5f2de26a7b630197320a5c28b0c7f8f233da892e2be894e7b32cfd1542436b8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7470/magpie-cli-linux-arm64"
      sha256 "840cc6ead2726d1c2571139d9fd75da47f52adb445f17bcb1187354e6d2326a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7470/magpie-cli-linux-amd64"
      sha256 "c806b30d12af3f372ce5a646169746209942342b36e71d3493916d43f0676109"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
