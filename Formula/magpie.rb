class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6452/magpie-cli-darwin-arm64"
      sha256 "689c849a73cf5b919baedf3078936a769b1b3af58d071713b07109795a9b66ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6452/magpie-cli-darwin-amd64"
      sha256 "15c70bbfffb4c8b21937199f87340687db6210367e54d2d347d6c214ebf18730"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6452/magpie-cli-linux-arm64"
      sha256 "c52c534406a4899a7b106ba41c25deab14f397f9954b043fc9faf4fca1ae31fc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6452/magpie-cli-linux-amd64"
      sha256 "ff62fbe68c081cdf67ae1e54d6bc4e725371979eacd2c11eab96e7764796cf25"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
