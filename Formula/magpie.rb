class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8214/magpie-cli-darwin-arm64"
      sha256 "6c3f075c1543d39f459a5f2103eb354b367d6a1423830f247a882d6dd144703e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8214/magpie-cli-darwin-amd64"
      sha256 "36ddbedf434da668e389ec47169998b74746169ec4326ed85c5341b8e78e2d64"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8214/magpie-cli-linux-arm64"
      sha256 "015166c4c85e69abd94b778b308126aafdd15371405136dc9f685c62f05fb59c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8214/magpie-cli-linux-amd64"
      sha256 "860c7f51f5075f869fee40c18cd4809f3f999d33323331ac0ec8455fb4f8afb6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
