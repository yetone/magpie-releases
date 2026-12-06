class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5834/magpie-cli-darwin-arm64"
      sha256 "a1560baf003906b491f4aad3ccb78d43567defd2f4321095fa939bdceb0a1dbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5834/magpie-cli-darwin-amd64"
      sha256 "ad57908a3fdf68ea703ec8fe963911aae78019d0d0b491cbc94762449b976d5d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5834/magpie-cli-linux-arm64"
      sha256 "e7a1a01b52ff6fd85f1bd979891c27cb6798b6fd4370f8f72db626633b39b556"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5834/magpie-cli-linux-amd64"
      sha256 "666c1fb6fd8d664d40cdef1b97a51fd3227db89877655576da3a2184c79840e8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
