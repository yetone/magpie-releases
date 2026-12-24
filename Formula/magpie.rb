class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7455/magpie-cli-darwin-arm64"
      sha256 "d100060275de94c57814b9539102420c707fb6c67b486f3d70a70884b2fa8412"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7455/magpie-cli-darwin-amd64"
      sha256 "32ddee91a1dae899bdb4af6898db25363aa1c374f523e572b786411b764efe7b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7455/magpie-cli-linux-arm64"
      sha256 "cbd3102b2bc6a21857cd7f542c9d82dba8b084a74dd266482be0a6f4883b2dba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7455/magpie-cli-linux-amd64"
      sha256 "41c26ea7b1268b3d06ca03f56559e068a8c4726603c330a22ef492e7a6fce0d1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
