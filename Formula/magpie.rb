class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7490/magpie-cli-darwin-arm64"
      sha256 "e4856b3cfa261cfa4ce7ef126affcb1ddb48563487302b024b6583a808b0e9ae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7490/magpie-cli-darwin-amd64"
      sha256 "0bcb874e5f50f30fadda20b4f5e979d4da36c2a2726a45d98be8a675d6614028"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7490/magpie-cli-linux-arm64"
      sha256 "f66f55fe6b09500d92e8dedede8f025564af6f3b25c8f12385413a721bc9ffc8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7490/magpie-cli-linux-amd64"
      sha256 "31567a63862baaefa1cf6fd60dfccb62fe245e10a13d1fe6506315bc90d36641"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
