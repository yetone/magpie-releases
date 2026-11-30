class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5225/magpie-cli-darwin-arm64"
      sha256 "dd372f64298a96b66e6dc847cba226c6943fc57cd94b965a26744880d9e53816"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5225/magpie-cli-darwin-amd64"
      sha256 "3eab0a9ca15c6bf9ec3d903f8feada305720cc177a9ecb6da97acf49e282877e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5225/magpie-cli-linux-arm64"
      sha256 "fd9a22d581025120aa15a279dc07988c7a49918b7c92cf37b5187f031b4ad1e0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5225/magpie-cli-linux-amd64"
      sha256 "16e2be91811d7143d8dd3df6342c3dd44b53c033c109cf3907bd0ed5ebbcf9ea"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
