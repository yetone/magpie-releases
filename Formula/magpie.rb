class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5235/magpie-cli-darwin-arm64"
      sha256 "1f47333e4b3ead8999ad7b9f65b63cd855047c5dbbff6d068fcadf460fcfe28e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5235/magpie-cli-darwin-amd64"
      sha256 "996226c4b9af539beee2a96714e9ede2d4fa11391625f5a875580d2fdc4464ec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5235/magpie-cli-linux-arm64"
      sha256 "d1481f7de04971285f204e439a8a2f155e9612817951a0712b42eda9ea43a52b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5235/magpie-cli-linux-amd64"
      sha256 "ae690f8037753312632e4c6c91e55a6f834c1e1bff3eab82b3fbbcbaa697360d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
