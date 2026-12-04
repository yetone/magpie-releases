class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5612/magpie-cli-darwin-arm64"
      sha256 "6c94111b6efaa5e34af034e90993f7f5ae97c28ef1a77e10a8fd18d1df777c08"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5612/magpie-cli-darwin-amd64"
      sha256 "4685221cd0d7588b21a18b361b6226212e5d8691e9f063ce01ee09142fa2ae71"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5612/magpie-cli-linux-arm64"
      sha256 "7a6da0eb2cc0f4e1ea5f9cc1d52636759b12dd8c9a76e32837810bbcd90a536f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5612/magpie-cli-linux-amd64"
      sha256 "c119031c928eb9aca2f361470d92e1672fb49205d44ff8504955da94aa348a07"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
