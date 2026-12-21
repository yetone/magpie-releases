class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6996/magpie-cli-darwin-arm64"
      sha256 "64d37f621c1e9a5924e06c742e86124dce545b0086d5ad0afbe4b2b76c4c491e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6996/magpie-cli-darwin-amd64"
      sha256 "236e61850564016e339dcef1cf457b8fe58542d168e4f5cd252d73726c3a6d9a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6996/magpie-cli-linux-arm64"
      sha256 "ecb0058d7595cccbe47da07ab8279619b31bdb3929626146292622bc92fc0498"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6996/magpie-cli-linux-amd64"
      sha256 "f77132c8e360e579d281c6ac1565b735e88549bab9a3d12d0a4bacb3c2a1bfc9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
