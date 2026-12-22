class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7059/magpie-cli-darwin-arm64"
      sha256 "02e8f5662defd84c67fa20ce684c7af516bb751e3c2cbbd4855ec0e2df050f02"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7059/magpie-cli-darwin-amd64"
      sha256 "7d84162786ffee10108c7a1a65399d650cf9400f6aea54e2f98f2261d1485a2a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7059/magpie-cli-linux-arm64"
      sha256 "a3429bb2ab5cc78a99181689c36a3eb13efd9cb3f7611ff463fedc023411728f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7059/magpie-cli-linux-amd64"
      sha256 "39399b5dcb81060f0f37eb752e64342d8651e92550d209f02f57ef4637f271b5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
