class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7204/magpie-cli-darwin-arm64"
      sha256 "83f703a2ed533886a2df509708ed4558df00d2e0a0d8c474bdbc8087a1da45ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7204/magpie-cli-darwin-amd64"
      sha256 "6082ecbc7d33e88a6fd7d198a7c2e939e2ea0b8dbf836146d3770a454f54b50a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7204/magpie-cli-linux-arm64"
      sha256 "c1abfef87f8d435b4b0b9936e97f30ae4cc24314e1c50e5769f3099db062c226"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7204/magpie-cli-linux-amd64"
      sha256 "929a62a833f72eb071af4561f79fc405844e39a67532988e1ea8107ff82073f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
