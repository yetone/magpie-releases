class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6604/magpie-cli-darwin-arm64"
      sha256 "250e18ab44eeef3794b77bc00fc96cdb137e7e25c9ca203a5a7abda49b2cd632"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6604/magpie-cli-darwin-amd64"
      sha256 "ed677d31560f95cfb64c86c876dc79047d21cfa2a79c783f0e4b9e924075a945"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6604/magpie-cli-linux-arm64"
      sha256 "f3dc478ea44643b5a5e9909b3e2e5843209c7630bd690966541fb34c0f8f9825"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6604/magpie-cli-linux-amd64"
      sha256 "765ee7f35fd0d93fb3a1c97eae3665fe7dc7bd622f075e9b949bc00b54c3eb19"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
