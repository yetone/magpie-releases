class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7071/magpie-cli-darwin-arm64"
      sha256 "3b06f45cb63060234cfbad23f74e828c7b415f24943b5af9665fcfac4fb5cada"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7071/magpie-cli-darwin-amd64"
      sha256 "ae54becbcfe50e68f30f0a978c76705d47fefeace0b635916888ef95db59e8b4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7071/magpie-cli-linux-arm64"
      sha256 "7e5652692b4e0c16cedc92e61439f3c2f7544466754005f1b5f4f8bf065a6529"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7071/magpie-cli-linux-amd64"
      sha256 "c759de9ac2558084bad15d39b2de4532c448f150ef646823c5b1b4a6be00ce01"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
