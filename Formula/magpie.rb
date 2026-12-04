class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5587/magpie-cli-darwin-arm64"
      sha256 "8162c9a04b6e1430e0289b9c1b0ce3d8ca2033d51a1674b1018846147cb6dc99"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5587/magpie-cli-darwin-amd64"
      sha256 "1a90032920b554ac96224920912f7c54871ffd772c067d2f2b0d88fc9df46a39"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5587/magpie-cli-linux-arm64"
      sha256 "cc09d9cbfd42584d4de892cd4a10f988206f0779a6a894885fcdf8fe32160ce0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5587/magpie-cli-linux-amd64"
      sha256 "46ad33aa49b7da9ed7cafd3cfd9557e6d50a44cfff1b46aa7cac1d8234a2e22b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
