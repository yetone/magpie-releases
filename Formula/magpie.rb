class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7565/magpie-cli-darwin-arm64"
      sha256 "647d870ba7e4dba1d8cc2882687b277ceea255ef8c7ff1a72107d7c60b6da860"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7565/magpie-cli-darwin-amd64"
      sha256 "27f47c08c7951049a98695f353f1a4bcb062a8c2c5b935876b525e2f5fdf2e37"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7565/magpie-cli-linux-arm64"
      sha256 "ef2bc9df0deb4ba08bc9e3c19dce05d9fadc85ed7605492d17df4f9eb2dfb395"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7565/magpie-cli-linux-amd64"
      sha256 "5791de56a1df1fa80275183805c501146710d4ccdd5f35acd6e1a07f6eb07dca"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
