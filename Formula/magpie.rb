class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7933/magpie-cli-darwin-arm64"
      sha256 "e9b2988b9c1e471a2349420ac400123a8f0788360ccd0cc7f9b710efd5505bd0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7933/magpie-cli-darwin-amd64"
      sha256 "12ecd38134921f84f0c3cac419bfa508db4944152fdeda58d48ed002d2389a0d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7933/magpie-cli-linux-arm64"
      sha256 "0131ac51fbd98b7b1039bbd4b628bb962abcfcaf686a6e4b922c2196a6f6f25d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7933/magpie-cli-linux-amd64"
      sha256 "caf87377a0a553705bc0cd0b750e90f54a6a36d15ef85b049deadb4b6058f583"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
