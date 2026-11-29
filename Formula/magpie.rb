class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5063/magpie-cli-darwin-arm64"
      sha256 "b7f5df2756e1df04fd6bb77aeef26c599647f7a54337788d2a872bab252fc828"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5063/magpie-cli-darwin-amd64"
      sha256 "bbeefac67dd9b9005005a7f5937465075bf24e8f2301ffa3f8b2d90a2b0f4602"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5063/magpie-cli-linux-arm64"
      sha256 "1b4aa13082e4de37588c6834ebb047581f0b53fbff7cf0bc8931e1d2a73dcf01"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5063/magpie-cli-linux-amd64"
      sha256 "99b3812cf0d67a0b3f22e75486fe2b9db5634d816b67cd4b309005da0d74e20f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
