class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5511/magpie-cli-darwin-arm64"
      sha256 "ccdf9b97f240c292a7e5d069541df9ab321ac47ef152b741fa23dec9ce02f7b6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5511/magpie-cli-darwin-amd64"
      sha256 "539a2079dd60398243e8439f78a5f7fbf0f0d564d95484b97b1adac623d24dfe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5511/magpie-cli-linux-arm64"
      sha256 "192e46a01eade0c776ee372f95b326354c15648bf1fc14be62bcd3ed76dcfa5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5511/magpie-cli-linux-amd64"
      sha256 "78933596679c87e680221e5ca5ad9fb1350618bae372ff39d4478f4c909ec53d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
