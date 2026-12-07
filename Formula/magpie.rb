class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5893/magpie-cli-darwin-arm64"
      sha256 "4868b652b9d2f5859e778af4f96af55be780fc1224dc9694004a67f77bef1db9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5893/magpie-cli-darwin-amd64"
      sha256 "e1503016809e795a607df5beb561767971db1a702e86d43e5d741f33a57c85e4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5893/magpie-cli-linux-arm64"
      sha256 "a4b5ef4a70ea14ec23bbd2a408552086618b9b56e2eeefe18df9e4ffe5dfa96d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5893/magpie-cli-linux-amd64"
      sha256 "55c6834d74dbcc983d3b10e48a1c0c7297d6061d965ff038052ae058ca9a430a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
