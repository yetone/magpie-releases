class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7912/magpie-cli-darwin-arm64"
      sha256 "851cb4bd5d997fa543d1aa7fdbffce53b20bd3e657c1f98b7380116a86b5d2ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7912/magpie-cli-darwin-amd64"
      sha256 "0216db408e815126d353e454f249c3adf4080afb09076a953954b1b453de678a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7912/magpie-cli-linux-arm64"
      sha256 "66f5d1caaacbf711dcb6da4fa513177924b4652ee3f4fb90c2397ffed1fdcfd9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7912/magpie-cli-linux-amd64"
      sha256 "8fd7a881c95000aef8b13152a8aa759bfd9dbf93859447badc668446d15281c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
