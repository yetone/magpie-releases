class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5297/magpie-cli-darwin-arm64"
      sha256 "a5ea491ec268ee0f1f149153d209960c36cec0daa78cd49fc002bc83ae4719f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5297/magpie-cli-darwin-amd64"
      sha256 "7164050a56b2c8acdbc3153c82e7bb5c294062870a5279b7ea7ecc1bc92d90d6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5297/magpie-cli-linux-arm64"
      sha256 "bebd3f2368ed7781f7b006b1946bba952796f2d9fed89fa44e362f73d45faffb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5297/magpie-cli-linux-amd64"
      sha256 "9443ef91df16260306234b09dc2f5f13d9b8158814e5ad7b8a0861fb83597da5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
