class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5926/magpie-cli-darwin-arm64"
      sha256 "1f591b961c0d920983a20890d14a028a6d2ce5437b8c371dc4e3973c60a544ae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5926/magpie-cli-darwin-amd64"
      sha256 "665c02f3e7a7b99c501d094f070bf89bcf3e0e3c5181cce8a7fb6898aa49c1c9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5926/magpie-cli-linux-arm64"
      sha256 "12b548984fa2fe777f59a38021624274e7ae44030e66aa15f6b0984e4506feab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5926/magpie-cli-linux-amd64"
      sha256 "4b04b8a3257fa247b85c3f169b659bdb87a89a2478ee1c3363014328c8266ed6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
