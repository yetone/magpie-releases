class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7251/magpie-cli-darwin-arm64"
      sha256 "ff516066ac0db68d7fc68ac57859d06209b691f0be2bff58476e98ad6093e01b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7251/magpie-cli-darwin-amd64"
      sha256 "5092dd876f64a95a5f440062d52e4aa7abd460204edf4d7ac3fca13423ac0623"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7251/magpie-cli-linux-arm64"
      sha256 "bddb51aae502f4abd50503312a376ea38fbb50f8572e3d3a9749b019bcd5543d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7251/magpie-cli-linux-amd64"
      sha256 "a097df191687c23cc7f233da79190308cdf241e1abecbee52f8452c70e070183"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
