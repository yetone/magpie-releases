class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6515/magpie-cli-darwin-arm64"
      sha256 "58ebc13d131199d8b9dfa3b414687a09ae4bed6206f2a177bdae1c69039f8dd5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6515/magpie-cli-darwin-amd64"
      sha256 "54aa4522c54380a29c246ec61d18a3ac7314c60bd8c1276db5711f3449045ef0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6515/magpie-cli-linux-arm64"
      sha256 "54e92f0cdfbc746648aa6fd85cf638b529b3e3ea8353397bbba8fd9dd4579dcc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6515/magpie-cli-linux-amd64"
      sha256 "dbbe74b3e70015ac4a9be75433ae1b17b7502421a61f14aba16af1b8393bbe34"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
