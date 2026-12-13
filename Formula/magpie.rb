class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6419/magpie-cli-darwin-arm64"
      sha256 "4d887827a022d68dc5120406aab92344dedf9cee93bae7eb5cdecacb828e6b5d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6419/magpie-cli-darwin-amd64"
      sha256 "9a47dc911b6adf8300d7e36f022d7c6f3c57f98af26b33569668d8e792aab3b9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6419/magpie-cli-linux-arm64"
      sha256 "129899f1473561c4eebefe23c95328c7c192e2e92b67ae270f04d34bc38b0c19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6419/magpie-cli-linux-amd64"
      sha256 "0024094e14f14444a284f7929024bd64b4b94eb0914cbdeb802313ac4d89780a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
