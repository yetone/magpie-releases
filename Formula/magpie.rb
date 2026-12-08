class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5974/magpie-cli-darwin-arm64"
      sha256 "8f07de2c9ff1b9493dc2abbd09902743007d014d8fe29b719e2d20440de1da1c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5974/magpie-cli-darwin-amd64"
      sha256 "2bf8c0dd03e4594209235dfdd91676484ff9fba24016a7d894646c45daaefd82"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5974/magpie-cli-linux-arm64"
      sha256 "cebb308bf2a123f44814a3b0fa560e9c722d3ce783ff52733ae1bc47f7342324"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5974/magpie-cli-linux-amd64"
      sha256 "747bfed624320a5c35fd6d9ab478eea45fd22fd28b31e46f513162b2f69d8d7f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
