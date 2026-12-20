class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6954/magpie-cli-darwin-arm64"
      sha256 "b25adcbcab896fddb15dd7793eb18a7d84f5f01c61249d678c1b5d63ddb19735"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6954/magpie-cli-darwin-amd64"
      sha256 "69b301dca174deff2f7652907aee8f14548182232b6bf84b0bc1bad4ac9d4b58"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6954/magpie-cli-linux-arm64"
      sha256 "bcf16d6e56db5ac6df85cf6698e78bd30072bfd0df852cf0826f259e30fc480c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6954/magpie-cli-linux-amd64"
      sha256 "790f57ec184883f7309b0277875ec827f31709bb651950953b6521578274af39"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
