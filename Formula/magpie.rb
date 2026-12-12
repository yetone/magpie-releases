class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6326/magpie-cli-darwin-arm64"
      sha256 "0d05d509886e63c7d9e2b8c6866221d064f652e41375127a19d5132b25d769eb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6326/magpie-cli-darwin-amd64"
      sha256 "495d3475bc33755324ff08eec2002ad33ad1c88747e0beef0c234704753d46b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6326/magpie-cli-linux-arm64"
      sha256 "c3d2c1c57fa6e16a63a3df3f5b75dfad9e2970b9f9f5ca8ca857ba4a85b20254"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6326/magpie-cli-linux-amd64"
      sha256 "427b992c2b43cd64a7300bb8df447f5ab951b81d75872b18d679de9fd7f1d17d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
