class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6120/magpie-cli-darwin-arm64"
      sha256 "efb295b3ddfa6a3e49b4ff31aa4d67eb1029ca4e9f9037667be34bdf3cb32e54"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6120/magpie-cli-darwin-amd64"
      sha256 "8e001d28aba06c197d0d99a57b4a0472361eed56cbe0f59fc5d881170390b232"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6120/magpie-cli-linux-arm64"
      sha256 "74863ffa37205a6de31830021e95bf4ae93b06a66710300261e6e996191b5e0e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6120/magpie-cli-linux-amd64"
      sha256 "0f2495118d025dbd442a891e559aa4d685c3b4b7203e5b8d855921d5bedfc0f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
