class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7789/magpie-cli-darwin-arm64"
      sha256 "ccfe4822e0b2568701a5ddc14a674df9a039995cea3ae8b4532d71a833c1881b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7789/magpie-cli-darwin-amd64"
      sha256 "2e0df4919da45e091b0ebb9ac6d73be5a6024e1c7a18bf72834b31bb02ca3b2d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7789/magpie-cli-linux-arm64"
      sha256 "589057da54d92bc80b8a8efecee5418daec9a5128d50dfb6d39c29eaf41dec1d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7789/magpie-cli-linux-amd64"
      sha256 "aaebf66280b1ea6fb1b4dfe667d1061b6377505805da896cd4f3849077a27ae7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
