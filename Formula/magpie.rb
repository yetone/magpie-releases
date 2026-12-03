class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5456/magpie-cli-darwin-arm64"
      sha256 "a051249198bf91945334fbf1e683c9f573e5d4037c371540885b3a30809b8f86"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5456/magpie-cli-darwin-amd64"
      sha256 "aeae7a0b9530b298119eb61810e40a4a781d8aa375d083f1d2c2adf5c8d08818"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5456/magpie-cli-linux-arm64"
      sha256 "4a14b0fefdb415b3a99ae2f3614911ea4d57671d959f648e9bb7a84c60ef1f9c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5456/magpie-cli-linux-amd64"
      sha256 "1c1eec7e819d94a873701eb053f43dc21d43400bdf64452b482f79121885cfe2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
