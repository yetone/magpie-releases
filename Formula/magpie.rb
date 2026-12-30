class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8067/magpie-cli-darwin-arm64"
      sha256 "3b159c7937f4bdb29641c3865833810f001ef1e8456dd948769caa229c494461"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8067/magpie-cli-darwin-amd64"
      sha256 "c49d66b5e1c8e0206d708cf749e4840cd0ff8407bf063bf4bcda8419d2043f18"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8067/magpie-cli-linux-arm64"
      sha256 "32daa00d99379f259de149b15a46d1e7fda67819ede5123a741ad0c1f73065c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8067/magpie-cli-linux-amd64"
      sha256 "c367e6644c0f3bbabab2918307ad10b56d26d53bbd513e02b378071af2b3fc0f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
