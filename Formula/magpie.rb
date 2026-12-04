class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5641/magpie-cli-darwin-arm64"
      sha256 "822ba37bed72a90228432b2926db0851c1c96f285ab96eaf3a4f3584656cb17f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5641/magpie-cli-darwin-amd64"
      sha256 "f085f6a0c6e88af7515a48934df7cb85206cbb4ba1b8d15ee845c292159b0b63"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5641/magpie-cli-linux-arm64"
      sha256 "c1781c5cc9dd6a47cde52b50ea23f3d5627430a95ef825b228441fe1f6c52a06"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5641/magpie-cli-linux-amd64"
      sha256 "c04a1b3e6c52b83b5ee5ec776600d9193126cf58f5bbd41c20e25bfcbf2a25ee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
