class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7790/magpie-cli-darwin-arm64"
      sha256 "1d1b6eea0c30e5c67a5f950e6adadf9bf87ce8c6bd3ddca1864851ab294e1589"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7790/magpie-cli-darwin-amd64"
      sha256 "d13cd0349b502cb4194fc42059d459e1524984d482797d22c54e5890eb912fa0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7790/magpie-cli-linux-arm64"
      sha256 "5d57079effacb37add4ae76508297e0b8f7e853611709c63356efa29b1739dc1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7790/magpie-cli-linux-amd64"
      sha256 "48923bd7453b000535ff20cf9fd76c4e84ae17c89c8100a8106ec8b79b5c4da4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
