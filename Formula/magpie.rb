class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6227/magpie-cli-darwin-arm64"
      sha256 "63189416808c79da46a310352360a55304aacd19331f21d9e5f1162e0584c120"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6227/magpie-cli-darwin-amd64"
      sha256 "9785bd2335b9cf4bb44592a035f96551a20f1b95cb925584d0f59a0ba6778479"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6227/magpie-cli-linux-arm64"
      sha256 "9ea209d675d44c69c67f3ddd8b6039e3e69ff893c5bf2a34a1a84d57ae1de4e0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6227/magpie-cli-linux-amd64"
      sha256 "90f69a313d9b99abb48d2f00a02fcbe4828489fa37a5e1b5db17ad5a69776647"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
