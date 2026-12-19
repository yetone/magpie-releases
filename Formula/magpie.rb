class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6809/magpie-cli-darwin-arm64"
      sha256 "490bacdcefec4fc3b40005a88105666c47b9037aca9803c0a2aa46c3576d5e2c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6809/magpie-cli-darwin-amd64"
      sha256 "2ce5be42d5811db5bcceebdad0265d713dc600e1f8f17a0f86c003fdb09ecb67"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6809/magpie-cli-linux-arm64"
      sha256 "2e1d97a3087e79f757a0f5d27b827beabca6f1462f937b77ce55d0411faaa569"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6809/magpie-cli-linux-amd64"
      sha256 "ce32ca03a2e7dacb7f68ade85c1fc2717b795938027a88a4be0e39f98b98ad07"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
