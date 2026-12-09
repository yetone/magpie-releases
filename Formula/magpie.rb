class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6017/magpie-cli-darwin-arm64"
      sha256 "89d1a6fc2acbaf6f09db9228278cfbd558ff22845b1884e4c05ba20a6a2fd579"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6017/magpie-cli-darwin-amd64"
      sha256 "72ec2820749eef7b3ec3b9faec52df976c631ae6d5fa82eab820b80808f03802"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6017/magpie-cli-linux-arm64"
      sha256 "b6926c419f728a544147cef9bc0d1cf09cedf9375ce15287730d2ee9241526c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6017/magpie-cli-linux-amd64"
      sha256 "1998af77644a1be0981621b9538f8c8c06991f7de9e5f12ba53968fbb9474475"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
