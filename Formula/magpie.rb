class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6476/magpie-cli-darwin-arm64"
      sha256 "03ba73439ca8be756a194eacb69ac935bb7d0f2c2f0aafdc1c1ce3e4276aa8e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6476/magpie-cli-darwin-amd64"
      sha256 "0861d17c002d529f365b35ea3c6353ca2f8430b29e89d95b4cfa6e0a22c4a800"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6476/magpie-cli-linux-arm64"
      sha256 "e736bc4ac06f372f82eedb9c905913a90b0a0459cb29c3195b515e00bf722272"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6476/magpie-cli-linux-amd64"
      sha256 "56d978c83d8c23406c83a9445637790a488bdddf70a22663e928e7999c4dec07"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
