class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6192/magpie-cli-darwin-arm64"
      sha256 "2bed1c26c2b713cce3f0ea53304ef17e6d67a7ab0228fe830527086f6ce12355"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6192/magpie-cli-darwin-amd64"
      sha256 "5ad105dc8e937088574f4c187283b51b8663799f52598f0bdb1ef4a237d9878d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6192/magpie-cli-linux-arm64"
      sha256 "fd8329471c13d2c9776ba4f83289f5567e935d70d8f7ebc8eb08f28e8eabac06"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6192/magpie-cli-linux-amd64"
      sha256 "c35072eb3deed07482249977ef54afe32a0720e362a57f7f1c9874646007ecd8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
