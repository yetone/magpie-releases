class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7356/magpie-cli-darwin-arm64"
      sha256 "4ba29300382047099772863c7d600a469edb3e32a66845a073937a3dabbb6203"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7356/magpie-cli-darwin-amd64"
      sha256 "9d5156a7b2da32f15eabeea48b3ec9720ec0421e834178e94258164e27515499"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7356/magpie-cli-linux-arm64"
      sha256 "57ee442b01d9a4d4f982583c400041e753b857d182ff648797516a94e48899fc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7356/magpie-cli-linux-amd64"
      sha256 "cd6b66517d37a097825dd05fb8ffba857805f31e768be1c764cafc714346e577"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
