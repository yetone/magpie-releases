class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7141/magpie-cli-darwin-arm64"
      sha256 "5f5c1bc55644c43a2687a75e14213c7cc3b58fe78b9435e52b207c63b908d424"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7141/magpie-cli-darwin-amd64"
      sha256 "5ac86ec0f21e01707a7bbdb8a5bbc2eae6be3a3f8a12e10430606a1ad25ffab2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7141/magpie-cli-linux-arm64"
      sha256 "b8b197e631c2c3a4054da1666a1719916de3e108e144aa51373f19069f191bdc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7141/magpie-cli-linux-amd64"
      sha256 "c39819dfc1d0a8a90e6be6457ad405f9e3a3bc1853fa2466b8c2161ab9451fff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
