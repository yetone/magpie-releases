class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7819/magpie-cli-darwin-arm64"
      sha256 "884251c9d6915c690f10b2c2ffe88bf5bfce76e6fad67e75d19d8fae064e5b82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7819/magpie-cli-darwin-amd64"
      sha256 "a9965a8c9bf1533b6e679ce82394331417cbf97bdb732836d56eabdcbf5319ba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7819/magpie-cli-linux-arm64"
      sha256 "7b118b5b9432ba0d89f3da74d66fbe7ff7dfc25d23c8186e86f61e3fd360fb76"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7819/magpie-cli-linux-amd64"
      sha256 "86f053706feb61f3ffe3cd98ae3f1b7a4b7681d26a1cc0f26aac82da09972767"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
