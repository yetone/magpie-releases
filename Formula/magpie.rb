class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8110/magpie-cli-darwin-arm64"
      sha256 "6517239f45210744e7e7fac3af48df751a6f5293fae7e457550aae82bd607bbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8110/magpie-cli-darwin-amd64"
      sha256 "38fd5e96bfd1487dee93564c2c73748d78e5660b81924319253bd4d2512df818"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8110/magpie-cli-linux-arm64"
      sha256 "98885f80c8725883448799f909d49ac2a0dfc630fb9f9dbe27fa6f21acd41ab7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8110/magpie-cli-linux-amd64"
      sha256 "8c9b53156785f8e323fa9033372da23ee85d804cc136fa8ea03fb5134f3f794f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
