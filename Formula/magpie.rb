class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5291/magpie-cli-darwin-arm64"
      sha256 "f860a7ee263bb12e470fe661b19ed7c9814479a19bf976754844e04df6aabc7f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5291/magpie-cli-darwin-amd64"
      sha256 "2965b85973c928478e5257f5362a6af0dff8314bed6c520898adaa1cde747ddc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5291/magpie-cli-linux-arm64"
      sha256 "dac0aeb89851ff20c42b07fd5075e8dc6c42cb4c8a5f4f5daa0c91e71bc6f0dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5291/magpie-cli-linux-amd64"
      sha256 "ceab07f911cd06cb331f917efbc82f704ef965acd566bb09fc50c4c4c9c8da19"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
