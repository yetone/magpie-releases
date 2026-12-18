class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6701/magpie-cli-darwin-arm64"
      sha256 "465f0a1320e64991fd9051e4cc914fe53a920d0fce9d0d90113567a2f7d8e2c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6701/magpie-cli-darwin-amd64"
      sha256 "d229e4eeaefb9f1c7d58fdb3258d17a997328b5d90d0acf994f3df92b103dfc9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6701/magpie-cli-linux-arm64"
      sha256 "8be38543304640b41f3f4718144ade9ad0151cbf71343d98476103f6b6946eba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6701/magpie-cli-linux-amd64"
      sha256 "2a38ebc213547c462a39a282cb5cd9f72cce2dbf0adcd438a7d341e6aa856396"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
