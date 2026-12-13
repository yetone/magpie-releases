class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6374/magpie-cli-darwin-arm64"
      sha256 "c69ff04568fad56f3e15720fce570cdef3efc20e4a2b2b50fce2313f289748e2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6374/magpie-cli-darwin-amd64"
      sha256 "0765c8e2f294c8169f63f3fede4dff7fa2753b7339f29dd00d0eb564d25d21c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6374/magpie-cli-linux-arm64"
      sha256 "2be8ccced5ab61bee25960d702425eac1902088461340a38b4dfd7fa222fd142"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6374/magpie-cli-linux-amd64"
      sha256 "4b3fb81495c8f67ff5908408ae2af69aebae5237f2d2fb2971625d8011a48dcb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
