class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8132/magpie-cli-darwin-arm64"
      sha256 "02f6c3f5f6b62b0e07b7674cafd500ddae5545a44248c8a8ba353f4f5ab6f3e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8132/magpie-cli-darwin-amd64"
      sha256 "871a098a3f7d42e2d65a848265d64f9fc64da2ec38a633ce7f32aca36befa70e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8132/magpie-cli-linux-arm64"
      sha256 "d21255005d16d72a4ec1828f28638171a1105371e2aa7a3dc4dc6423fc14bfb3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8132/magpie-cli-linux-amd64"
      sha256 "ba6010d9c65a058e65adf8b8d84238d23d4f713814569ed6f8135dce527b9061"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
