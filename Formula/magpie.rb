class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5257/magpie-cli-darwin-arm64"
      sha256 "dc472ff3bd2bb4c8271df6140beca618237298f5db6f8c074853d7f24b50190d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5257/magpie-cli-darwin-amd64"
      sha256 "b8b3b3d8d4ae7b815a48bacb679250afd0ebd7d20976df5fe8458a0d9389f3f9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5257/magpie-cli-linux-arm64"
      sha256 "b3b6c041dd2b9289769ed13ecf0d99a0a08d378921f97c3c53ec9534471b3271"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5257/magpie-cli-linux-amd64"
      sha256 "7299c5cefb8c91f6fdae90cca339c8492d6c57e638acfbd9da41303ed490a9e6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
