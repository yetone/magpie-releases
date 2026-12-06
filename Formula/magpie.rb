class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5806/magpie-cli-darwin-arm64"
      sha256 "464230b5cca65e1af716274b93ed11b5312733245fefad3ff494326c05104530"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5806/magpie-cli-darwin-amd64"
      sha256 "de2463b54abd9abedb4ec96fbc1bd7c1828d5e80acd1daf6f480e63222179ec9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5806/magpie-cli-linux-arm64"
      sha256 "45fa5f7e05f335c692d6287fda661cb00bdee6301c7db539285abe4bca72c170"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5806/magpie-cli-linux-amd64"
      sha256 "7e028df838c8faea1edb51c514b01a1d2188e4f170d63db1387d87b514ae0e0b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
