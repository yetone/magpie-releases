class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7408/magpie-cli-darwin-arm64"
      sha256 "cffaac7649d9e628f2c332dbd7024025c01396ccb24c49857c187362ee6ae97a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7408/magpie-cli-darwin-amd64"
      sha256 "2b730003623f8c405ce84727749eb0a95a7a99889ae8587b2eef82d84bd9804f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7408/magpie-cli-linux-arm64"
      sha256 "0e59601a4b42414bbf07cf3a9c4146f05bf1f20b7a93d0dc467a261dac82bcb8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7408/magpie-cli-linux-amd64"
      sha256 "a8b88a6bfd962e1691bb2769459fc55d4caf485e1db91797c7a8e0d9276cd2fe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
