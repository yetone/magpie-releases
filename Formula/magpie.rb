class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8016/magpie-cli-darwin-arm64"
      sha256 "d5a06342871c584d0cb342529cb926b033d15e6f07092d4d78132f0af38146f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8016/magpie-cli-darwin-amd64"
      sha256 "dbd623bf5a688e44feb9b29286e0b4bc834a450f4a9fcf02d563367a10711d6b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8016/magpie-cli-linux-arm64"
      sha256 "b298536122b9a8e22b8b390fcc3ea99bcd398a61760f364810d144dce038193c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8016/magpie-cli-linux-amd64"
      sha256 "4dc1fcdff6ef91af09e4e741f32ce9e1e820346672426e23f630ff2fcc4b465d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
