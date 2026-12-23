class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7270/magpie-cli-darwin-arm64"
      sha256 "ac474bd83faf7ca91ca5788d46abab0ffafd9278840c12c515c0dd5f32dc2aee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7270/magpie-cli-darwin-amd64"
      sha256 "d05ba1c09a57bf0ae9ad3735009e12e20d14ffa55bef20e1bb858a92da07341a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7270/magpie-cli-linux-arm64"
      sha256 "fc0e4202bb7844103cfae739e3e0d9d04d7d4f04039f3aff8c91c5b270e898c0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7270/magpie-cli-linux-amd64"
      sha256 "f2af1e71d8973f4b46a26f5d7a99218352e7bf521c6e0b64114abe193c9ebaee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
