class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6523/magpie-cli-darwin-arm64"
      sha256 "35fcc431b4271469ae41ff8051463ef15dd0b2a36be91b19898250cdb974080d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6523/magpie-cli-darwin-amd64"
      sha256 "36c08f8920f165bcf205c99f7f6b50bc5d5cf7cf7f4e21864b3aeec9f21621bf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6523/magpie-cli-linux-arm64"
      sha256 "53553af2d44ab9a7dc3783b4f7076c50dd8f7fb4e2645b97ac74e1d4805359ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6523/magpie-cli-linux-amd64"
      sha256 "5b3835daa103a5872094af5fdcc232988d28aae7df0b799d69b68ca33699befa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
