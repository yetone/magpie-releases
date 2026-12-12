class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6316/magpie-cli-darwin-arm64"
      sha256 "0d366d343e9edc8e9c1c31b1d47d295712fbdc11797f1a71e9ffbcd8bd65ab5c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6316/magpie-cli-darwin-amd64"
      sha256 "72da34eb425616c1f204f63f993334d40bebd96ca3767d6d0eff2001d7e1c624"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6316/magpie-cli-linux-arm64"
      sha256 "2b52ebfe53765c54601279e3d089e7584850d082bdbc3ea516dc375c84bca9b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6316/magpie-cli-linux-amd64"
      sha256 "7c15248d7a6edf8f4b67f39a7a60773a3a73f3fd88eec30c6248d6d6d4e7a1cf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
