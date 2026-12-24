class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7322/magpie-cli-darwin-arm64"
      sha256 "164b58e00d03c3938c15745ab3c544309309aa4cdda8454e4597464b57f9aa30"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7322/magpie-cli-darwin-amd64"
      sha256 "0a8b53d8851f135984255c80121497c5c48acb16bbe680789babf983260c1e96"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7322/magpie-cli-linux-arm64"
      sha256 "1c384bc7450e37d96bda6e25d4efece7010b071b7e9fc1bf11a314b6c042f203"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7322/magpie-cli-linux-amd64"
      sha256 "c721cc6ed983ab3ce78fd264b46043802b5a1f7ab6cb04c68280eabc73cabbe3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
