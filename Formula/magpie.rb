class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6420/magpie-cli-darwin-arm64"
      sha256 "e6b61e907de0bc903bad0a9bd1f152d92b849c3109c1429bbbfec31112403f27"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6420/magpie-cli-darwin-amd64"
      sha256 "1ffc1972a2df3ed10157bcf473d570df880c86345d6cf60b3ad90eeb5b9bb865"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6420/magpie-cli-linux-arm64"
      sha256 "4928f8c403d5afa996442ca1bd8a9864dc04ac8f1abc434f5484c18ffaf0d9ea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6420/magpie-cli-linux-amd64"
      sha256 "984e7d5b8c39b2297b611b296c5272e7a775db001294a7c6c776bc6850f7cf6b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
