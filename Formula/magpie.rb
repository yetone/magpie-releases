class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7919/magpie-cli-darwin-arm64"
      sha256 "d9b68cad948baa8bc2340a492a8d6ccffb9ef04cac880ad0f4eb734f24f70625"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7919/magpie-cli-darwin-amd64"
      sha256 "3cd25b38df4e85c5c1c1988d2cacc3b07d938f139686100b83145cef8017d288"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7919/magpie-cli-linux-arm64"
      sha256 "1e2acc4bc15f1204de522e2db323de7b0c17005d7bf918b10db5aa9f413a233e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7919/magpie-cli-linux-amd64"
      sha256 "a025fef64b47cd8c0daac73af2f854c90e3e5e88350808ce1d7b01c2a91c6fac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
