class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6876/magpie-cli-darwin-arm64"
      sha256 "07bddc66f29a98ea24d62f36e16335a23206aeadd91a643a235acfff51f69cd2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6876/magpie-cli-darwin-amd64"
      sha256 "b9414de79471d580ff618793b691915167cad9870061762c65bb791c620f4525"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6876/magpie-cli-linux-arm64"
      sha256 "72d6bd8945381c83fe00f548265583f3e40858c8aaa1d5715d2751cb276d495e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6876/magpie-cli-linux-amd64"
      sha256 "b3b73a33532bdecdaee200472c16316874d383c0ff65411cfa7152b429c43c0a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
