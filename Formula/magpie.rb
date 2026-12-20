class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6918/magpie-cli-darwin-arm64"
      sha256 "a2e13cdbdbde44add1132063eb150298c7998fdca24c8fe24ac125407b7f2d48"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6918/magpie-cli-darwin-amd64"
      sha256 "c086e386dd394d07f1d1b4441cdba6f1d6c92603b72b8225384ccfe418315d79"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6918/magpie-cli-linux-arm64"
      sha256 "e0be79c8ca21cdefb7290df1f812e55667983f8668fd86d0e0a80f503a94fbbb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6918/magpie-cli-linux-amd64"
      sha256 "86078f52f590fe3b5579d2f8645a940fd941e08c319f5146fcedb19121c88d6e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
