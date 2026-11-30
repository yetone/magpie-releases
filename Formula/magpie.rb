class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5145/magpie-cli-darwin-arm64"
      sha256 "ddae3e51c80582d60082c9e7fe4aab78301fe4bb852c875e0ba1955439379168"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5145/magpie-cli-darwin-amd64"
      sha256 "dd2fd92be1d444706434884497f72a9652a0a3c53a038d0b59bc87f64bc0ffc2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5145/magpie-cli-linux-arm64"
      sha256 "2cece26fc5db1eda3097e83e0473ee2213e8e38eabcab9872350df3305ce7423"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5145/magpie-cli-linux-amd64"
      sha256 "2dec1731299803eb5aa82d27821e8af97a084430c34957145c73444d7ea46754"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
