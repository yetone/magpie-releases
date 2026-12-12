class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6342/magpie-cli-darwin-arm64"
      sha256 "227564ef658248a1290dba13051a779fc9c026d3a5ba6093b321c551af38bcde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6342/magpie-cli-darwin-amd64"
      sha256 "8616babb6e68b1afcfb017379bff41cee1d8cdf44beb00cb8cff1bbda9cd34a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6342/magpie-cli-linux-arm64"
      sha256 "1369b49e0c41b8d161a4b74a2f983de83f4f25327ce32c89c45b42d11af09b3a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6342/magpie-cli-linux-amd64"
      sha256 "0931ed63322a9e8fec71d7ad1e66927f37ea0e655e0c3a5ad60de82ea4cdb91c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
