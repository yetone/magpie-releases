class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6562/magpie-cli-darwin-arm64"
      sha256 "d69efdc3e7c339c2b91d0078845aa536abbfb518e85e9397ce06995d02ff3dc7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6562/magpie-cli-darwin-amd64"
      sha256 "05928878a6dcf7a6642a9da55bff0c5786f643200cc6a8adfaf31337a8851f9a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6562/magpie-cli-linux-arm64"
      sha256 "333894aa9809a1248047444c5f88200c1e4d0d0786294403cbb278eb0f0ac895"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6562/magpie-cli-linux-amd64"
      sha256 "869b9265751d1fa6198604e8c7abda53a2c414169748c7cd2b27c4d89e5d5573"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
