class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6124/magpie-cli-darwin-arm64"
      sha256 "8bc79987c97af59fdba7e627a711e8be1e33517d82d8199bec5678212f4080f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6124/magpie-cli-darwin-amd64"
      sha256 "90a9a60fe5207dc9499a0b0a5f095995783356d6c99f743d7cb0d84fa023bf15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6124/magpie-cli-linux-arm64"
      sha256 "97d3ffd9fb796b0f85098386003322f0d57f807b28b30ad84ce73fdd94b9cd3f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6124/magpie-cli-linux-amd64"
      sha256 "a38ac648507e5dc01d0f9328199e5c13d763817b348b4eec26073f254c101573"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
