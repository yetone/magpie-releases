class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6444/magpie-cli-darwin-arm64"
      sha256 "caa545e259c6cef5a0294ef0cfbc305e6b43d4c429df59b01d79650da15af64b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6444/magpie-cli-darwin-amd64"
      sha256 "cd5b462419ce2e26601a929f20c17590d98c605b6d8e3240d621394159209f8e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6444/magpie-cli-linux-arm64"
      sha256 "51aea0470ba83836020eabbf9e16d7e27a77f0e2fa82d49d2186267a9e3b66e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6444/magpie-cli-linux-amd64"
      sha256 "bbde11324baa41f8ab36fd815b58af9fc24317f6071e8625e887032259b56b8e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
