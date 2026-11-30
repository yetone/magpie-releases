class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5212/magpie-cli-darwin-arm64"
      sha256 "6c8caa37ea8516bf681d4b5b9382e5c9f966fb3131bf1cc165bcab0ec5c731b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5212/magpie-cli-darwin-amd64"
      sha256 "3c4716920ba7939eba6b293c8f12389f0850364a1c5ec4e52ef5544f86f6165e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5212/magpie-cli-linux-arm64"
      sha256 "4be293a8ac423327a223f7e9748d78074912e231a6dbf3578aac5d7b9429f1ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5212/magpie-cli-linux-amd64"
      sha256 "b9b6fd568defc04f65c56829b310ea32b9ea4ef23c63dbc2bd2cdfbb30c9d47a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
