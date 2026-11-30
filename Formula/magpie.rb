class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5194/magpie-cli-darwin-arm64"
      sha256 "847a879407c5b85f01911825d7d6099e6506146b1dfce4e300b25c52c79e331d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5194/magpie-cli-darwin-amd64"
      sha256 "ec84ea8d3272d70b6c716b7c96a44ef24f72a45c532e9cb8421b2affd80143c1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5194/magpie-cli-linux-arm64"
      sha256 "8ccf9530eb64050207a2ef392946137985f4cb656913ba2c22d48056a4ef7f2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5194/magpie-cli-linux-amd64"
      sha256 "1eac843f3be86896a3daf0068c7defe633773a9ecaa3675bafb504f7b2741cde"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
