class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5265/magpie-cli-darwin-arm64"
      sha256 "5f562d0438ac27d94444b2447f399c222e1efa0921d41259811791f9c4dbad6c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5265/magpie-cli-darwin-amd64"
      sha256 "e8afa551f556ee026883c87b56b9844e94d66e0874df121ecacab85bebd4d558"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5265/magpie-cli-linux-arm64"
      sha256 "0b88c0266ef893ae0c0f457191b531ae589621e12b976da7f4a1169014f060fa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5265/magpie-cli-linux-amd64"
      sha256 "9be38d4bae036ed2a6a943a5ce44edfc1d02203f8fd2b382df476a5464ccf837"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
