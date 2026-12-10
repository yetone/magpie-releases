class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6083/magpie-cli-darwin-arm64"
      sha256 "54ebe5ae45189af18c26aac6657f24644bd51b85849aec4cb23869094019ce52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6083/magpie-cli-darwin-amd64"
      sha256 "ab4b52c37ec70cb237ca7c9085373bfa1b6644112032fea2123ffb765f01258f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6083/magpie-cli-linux-arm64"
      sha256 "569f654729696846df950bcf12fbc277276dff3f654330847f7483b9faedd4e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6083/magpie-cli-linux-amd64"
      sha256 "e436c6e0162cb9b8a1f3a96b6d6a8c902cdcddda6f74b709e2037fc7dcc682f2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
