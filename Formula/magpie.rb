class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8050/magpie-cli-darwin-arm64"
      sha256 "1a542494ff2aaff5c0bfc4f51257a0a0bcc8469122e22efa3a2013db97ccbd8a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8050/magpie-cli-darwin-amd64"
      sha256 "6d8b7a945efee7b8d03f72cdbceed8bc5ab39f992861d35413cbcd88c82dd8be"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8050/magpie-cli-linux-arm64"
      sha256 "24b1adec688709ae1892c4daeb425062dcc73405db220d4c2fdbfb52379b263c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8050/magpie-cli-linux-amd64"
      sha256 "6b1584152b1fe338227d7e2282efecd91f96cb5e98c0ee2478f19937f359c970"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
