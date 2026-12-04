class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5650/magpie-cli-darwin-arm64"
      sha256 "7c41ebd1cc535ebc82373ebf8f4e4f04d302b46222a46712c86256ab058eee13"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5650/magpie-cli-darwin-amd64"
      sha256 "0257560affe8d8acee34d441cfcdc629a49d9bae4081dc2f0696133956446d89"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5650/magpie-cli-linux-arm64"
      sha256 "75bbfdd31d5b386e26df27a9992ea63a3e6574c2e01aa793394134ffdbabf1c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5650/magpie-cli-linux-amd64"
      sha256 "79cf4766f1a1fafc7ec18ae11706ad0a13a9ab5796d12d909d5de970a57ac4c0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
