class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6430/magpie-cli-darwin-arm64"
      sha256 "c98aa024f1d280e0b6b27f65e0f2db1bbae9ccecd3c9092a381c783b5c247b3f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6430/magpie-cli-darwin-amd64"
      sha256 "bd4326b8547e0efbcd0a86d5f0d5f1167831b0c8657402275a2669933ee41037"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6430/magpie-cli-linux-arm64"
      sha256 "280eb93e1ffa8530babd6d2f5396b91de3c0565c5755bda6d8a16e1807db31b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6430/magpie-cli-linux-amd64"
      sha256 "01cd0f9cd9f39a0f510082d5b51a3b6a4e42768b75cb98bf392b49c23ea5d75c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
