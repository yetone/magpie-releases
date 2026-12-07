class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5883/magpie-cli-darwin-arm64"
      sha256 "134de5c8c8310049332e25931685fd393c5cc788b8e3c4366370b1a4841a59de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5883/magpie-cli-darwin-amd64"
      sha256 "7289e648c2585486d2116b202f29b0f026c90670e1530aa8ac6d3c968097ed5f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5883/magpie-cli-linux-arm64"
      sha256 "7432b929c8fcfc77cc4d0f5be072cbb91b3e8c5dcf5927524ad09eed6f8f9ac3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5883/magpie-cli-linux-amd64"
      sha256 "e528e34f7fa74efe2041523ad3f112237c0a382d9aa034a52ccaf0a831ff63bf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
