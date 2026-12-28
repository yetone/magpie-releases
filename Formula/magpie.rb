class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7923/magpie-cli-darwin-arm64"
      sha256 "d7ba4abcbd89fec230d61ce12bbf5d824d9290399cd1f05d7ba3a3b171548c56"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7923/magpie-cli-darwin-amd64"
      sha256 "22ae54363870ac8cbc9e8dc99c9d0f9efb693e0b9de17f8cf176919a2413511b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7923/magpie-cli-linux-arm64"
      sha256 "ad73ff392f974be8aa94c164b444c734ad8add32e02e3b0d324b618942b225b8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7923/magpie-cli-linux-amd64"
      sha256 "80a16c1a423ca155856f2be55fdfaa6a572e4f3c788049c290cc67a1311890c1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
