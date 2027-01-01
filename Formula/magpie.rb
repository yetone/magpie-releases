class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8234/magpie-cli-darwin-arm64"
      sha256 "f0b533c7d21c33ff749feeb4222306e6f49ecbaa1128fca17bfbec15b993ac8d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8234/magpie-cli-darwin-amd64"
      sha256 "f59e64984a08ecb9cf223a8389b1e9dc7171ed9beb67da877bb4837ef8910356"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8234/magpie-cli-linux-arm64"
      sha256 "df2c81ba16abdb3d322756f8effaa58ea0201e55939be2eb4539a7339e1b7303"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8234/magpie-cli-linux-amd64"
      sha256 "189dbedc878decce2846e9108ea6150439fa56c30844be6b4f1e3cc28f79cbbc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
