class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7115/magpie-cli-darwin-arm64"
      sha256 "707f3c8e38905d903b962bd850ffaa6079b86be115494c836d74fbfd3f2e5b04"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7115/magpie-cli-darwin-amd64"
      sha256 "9d1e13bf98741f212c6fbbfd1a93d02b71814260dd9a0f46be2b725e640dd3f9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7115/magpie-cli-linux-arm64"
      sha256 "6a24b546447cf68d0a881bcf9b0c66aaa1a197bd8a754a0e1b316f4e57b56e4c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7115/magpie-cli-linux-amd64"
      sha256 "c7e58c26d05620dfb3ff1f9483c57c1cb1a81fd482e2d301095383152b38c86a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
