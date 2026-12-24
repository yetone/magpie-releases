class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7410/magpie-cli-darwin-arm64"
      sha256 "d19ff9d16c252d03011d80a79cb8b83fd0fb4538cbc7f782302337eda1b81820"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7410/magpie-cli-darwin-amd64"
      sha256 "576cb8676e4bf9514da3e3b098c322d0e0f23ed263f0cf23c2971deaf3b4894b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7410/magpie-cli-linux-arm64"
      sha256 "5850c09363e60c8d5f3b516cfaddb1fd3fffe3641f8a238ea811a25e968f09ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7410/magpie-cli-linux-amd64"
      sha256 "02bf86673530e6b83d107b161a75228d11bdf5759eeeb97e1331207887b58e58"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
