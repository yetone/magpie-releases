class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7390/magpie-cli-darwin-arm64"
      sha256 "5302de606ad460f86238e2cb2c9993474a310d01e92b5eac60b6aff552ed3c8c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7390/magpie-cli-darwin-amd64"
      sha256 "9efc80c8cc035e85fc6aa9a590cefcd642180a39db93bd783688572e7ba7c76b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7390/magpie-cli-linux-arm64"
      sha256 "241c7198abb4b4a76f3e56a246fafccb40b86c01a154b24e6e710ae3810b6317"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7390/magpie-cli-linux-amd64"
      sha256 "7b8000defd1d59b4df33b836385b6e970e1868cca5523a94fd0c171a41af3640"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
