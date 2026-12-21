class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7016/magpie-cli-darwin-arm64"
      sha256 "4c7fa625e085dc450de653003e558e534b977a9a7cada6f22b9d0b2a69d59845"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7016/magpie-cli-darwin-amd64"
      sha256 "100ad5c75cab4b4e1405749a61468d044783a819115744556de0bb2f428764de"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7016/magpie-cli-linux-arm64"
      sha256 "3edd4f5379f7cba1b5fdf88ef4cf7486c3d87acd1f132852896448993750f894"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7016/magpie-cli-linux-amd64"
      sha256 "04b9b19d7b1e2464c3adb8d3ec76bcdb1524b58b3b6d1510c30c4c1411c673d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
