class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7275/magpie-cli-darwin-arm64"
      sha256 "9f8ab1b74c7de7dfbe2d55d03f1f570c52dc5f6cea0291edf0d35f7c400ff7ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7275/magpie-cli-darwin-amd64"
      sha256 "13ff57f731c251e557edac58c6731c8cc09f568ec142553678857a3d7399f8e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7275/magpie-cli-linux-arm64"
      sha256 "9fd67f543e9a1005a523e3d30ba3a653e97f3e78a5f914d92dfb8b14c59f6bd6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7275/magpie-cli-linux-amd64"
      sha256 "c4d4be0e3ba01d3d53ef9ca018363ee120c9665bfa8b760151701fb2785b7d09"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
