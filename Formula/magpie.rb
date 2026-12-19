class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6826/magpie-cli-darwin-arm64"
      sha256 "2cd9b1d607fa3d7ea672e9650696367ce700cfbba83fa33ba81124a97127556e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6826/magpie-cli-darwin-amd64"
      sha256 "2a6df24f61930c622a4bb8fe0273a2cf79b55d065527b21b3d06aeb8b401bc5f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6826/magpie-cli-linux-arm64"
      sha256 "c2acb934e85f2dcc31d42e385330699420f742800f21d5ba194f1109e60135dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6826/magpie-cli-linux-amd64"
      sha256 "5a78c1eaf077b8a28ab4747df5b93db84dac4ec3676687d337f06a468048180b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
