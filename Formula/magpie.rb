class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5492/magpie-cli-darwin-arm64"
      sha256 "913410e0a89749daa38736bfdd1176b9df2c12a9d1d4538e1493754555c11975"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5492/magpie-cli-darwin-amd64"
      sha256 "bc9fde99701d5a39ad19c20f0ab8add2a0b9a597b713b90e89138c36d0314d26"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5492/magpie-cli-linux-arm64"
      sha256 "e19e4e00abc56132697476e36064539861e462d6cba726370aeee4c421f6ab8f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5492/magpie-cli-linux-amd64"
      sha256 "4adabb3d480deb888f5b655abf774935b36f35ddfbb727db132843294bf656ff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
