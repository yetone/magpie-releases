class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7798/magpie-cli-darwin-arm64"
      sha256 "a11f57e860e10e15b16bf5ef947cc39295b8f433305f02b1a9bb9b0d64c44c74"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7798/magpie-cli-darwin-amd64"
      sha256 "c3aa3d4381d00fdfa42fe729d4a4e2aa23869f589e31a94e4a285862f5c70e9e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7798/magpie-cli-linux-arm64"
      sha256 "5210a0541ead7d5a26b38d83692f93c04df911f5cdb6da0739500b3288cf92bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7798/magpie-cli-linux-amd64"
      sha256 "46ee705f2f38f26aee1b512aa796334dc7ba2716c28c7509c8056401f52f7129"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
