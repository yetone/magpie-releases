class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6235/magpie-cli-darwin-arm64"
      sha256 "bf74208403c353db5fcc76785bec0ce8f57a48cba5f993a536de97a0821ebb8b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6235/magpie-cli-darwin-amd64"
      sha256 "0c6bc5eeddbcd3f5a7fa7e772c8a6c1de6ed1444cc24302afba65d3fdf107785"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6235/magpie-cli-linux-arm64"
      sha256 "9792cc3ff8f23f302959a79c2238980a052f8729785dd2136840ac78293780db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6235/magpie-cli-linux-amd64"
      sha256 "58f7f2cf5438ea16d947f764b5d53677dbdf410f0847b21ce12e3c2f266b1db7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
