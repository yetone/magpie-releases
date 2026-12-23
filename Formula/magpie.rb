class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7272/magpie-cli-darwin-arm64"
      sha256 "a8b2bde4cf6e4a691b78feecd124517481fac7be08c712f0590dddbd2d0d1c50"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7272/magpie-cli-darwin-amd64"
      sha256 "b846f27e535f72bb3aa4533787203de03cd35f709abee35447ce05f487100779"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7272/magpie-cli-linux-arm64"
      sha256 "240c404b155b02a2a9886ba0c0bfafedae4bdc0d0a3cdfb104e7d373e681518a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7272/magpie-cli-linux-amd64"
      sha256 "baefbb0168d62fc416f034a1c8d320ddc59810ef4a6de9bfced6c4d190fb4ef7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
