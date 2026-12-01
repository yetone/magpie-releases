class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5252/magpie-cli-darwin-arm64"
      sha256 "ec67b6497393ce41ba95ceab91876c5e8f7428963946db2b7546be2bf38f9415"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5252/magpie-cli-darwin-amd64"
      sha256 "97c8580888c1410c557735689f11d982aa2035835292fe2be559641cf622fc70"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5252/magpie-cli-linux-arm64"
      sha256 "435739520bdcc2e1107b57616ce7d42f94c30a7d4589a692546ab450019c337a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5252/magpie-cli-linux-amd64"
      sha256 "0ed35fd9a547d4d823939398c2f6312a2d9ca9184368b0b1db96cb0ef6458fe8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
