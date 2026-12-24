class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7539/magpie-cli-darwin-arm64"
      sha256 "602a4e9eff9b83ff2b39b049147ae48b4c1d7859579b78963e761c6bef04adfc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7539/magpie-cli-darwin-amd64"
      sha256 "2fcbaf27616ee8ce1e665ea9107e651db8719f12ccfd8c7d912b3a82e69b46da"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7539/magpie-cli-linux-arm64"
      sha256 "964b5520e60f27d9a18c52218426b70aaf7c15c49517543da493530114f0332b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7539/magpie-cli-linux-amd64"
      sha256 "913efafe544de4cd86d4120736be348d1f940cf6d9ced7b910c4af430e456e79"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
