class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6692/magpie-cli-darwin-arm64"
      sha256 "3f3873dd1d3d0aebf7dd5d952408adebdc7e056aafad9ce095616babe5cdc9f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6692/magpie-cli-darwin-amd64"
      sha256 "d99160d25d7631003442424f566e93d9d843231611624b59f34664290cf36623"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6692/magpie-cli-linux-arm64"
      sha256 "f5aef5aca8a88da178e0049683a70fdcb330f4d522133bf4a5316d298ab92966"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6692/magpie-cli-linux-amd64"
      sha256 "97122f22d8528bb0612b67caf1a0601c349eeb6559ab815db4670edfd14843bd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
