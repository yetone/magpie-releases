class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7119/magpie-cli-darwin-arm64"
      sha256 "69a71eb58937e74417ad637885b3cdbaa77886fdd54725deaf4053b05e967d9e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7119/magpie-cli-darwin-amd64"
      sha256 "bd70991941be388b80f0d017a36bcd90d460856bb6c2b7e307487f1c09d5ddfe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7119/magpie-cli-linux-arm64"
      sha256 "1c448153c5c4023ea1f13dabf1717a496d0686f7c753ceb82efc3c0ee2e86f6b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7119/magpie-cli-linux-amd64"
      sha256 "7d9f9609abb66ce0470364c7303d3d64f7af09d2d033a949b4da8111686d40d2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
