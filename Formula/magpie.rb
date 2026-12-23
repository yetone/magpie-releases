class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7237/magpie-cli-darwin-arm64"
      sha256 "922217c576e112ac89432529f3813d5f8456b1a343e1d6af6fea66c2e53c675e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7237/magpie-cli-darwin-amd64"
      sha256 "6336666072e5a1d023a8916a64a990d61db56b327086bde55140d7a3cf6b6471"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7237/magpie-cli-linux-arm64"
      sha256 "19b332d2365322021e6ab9558f42ca1ad355cfbfa8e45d690d4d8ecd4b639d69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7237/magpie-cli-linux-amd64"
      sha256 "8da0f4ddf2f73897730ec8d1bbb892e969b54c836b0f452fb1556cd20e6135be"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
