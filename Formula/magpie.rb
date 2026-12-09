class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6032/magpie-cli-darwin-arm64"
      sha256 "ec4c4870d4b33e03a297e90e676f2174e7166e6db65b2d83cde0eb9bd8a4cffc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6032/magpie-cli-darwin-amd64"
      sha256 "c2dbf89388d6f0548ce2d802719fc50b46f1c16bf4ad9f5c80ab2e002b1669dd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6032/magpie-cli-linux-arm64"
      sha256 "993dc09ae71c1e1c7f83f9c99cf20a2fdb077134d50179423a5eefdc8c392a68"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6032/magpie-cli-linux-amd64"
      sha256 "e12679b1fc1d0cbbffc735baf6ffe8d5a8a144b9865bbc3ed0de894bdb56eeb7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
