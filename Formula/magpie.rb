class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6165/magpie-cli-darwin-arm64"
      sha256 "ac3d7a06acc7e4a010d8da7ab92172d74dd71be9b407b94c2944bb3a01a0e652"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6165/magpie-cli-darwin-amd64"
      sha256 "c59952f329e0b2091b0dc2eb91585115ecf436505110ff74668df6678f9c741c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6165/magpie-cli-linux-arm64"
      sha256 "ebdd391a58187a95f851fc18f2dd12e83e0b75cdb1cfa984e01fddc226bf854e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6165/magpie-cli-linux-amd64"
      sha256 "410f139adbeb782ec21f2fcc2f4782e0aef3a9fde82af2148a524022b3f5f8b8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
