class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6510/magpie-cli-darwin-arm64"
      sha256 "51d26148599bb1d08911179c22d59cfa9311226096d2d118ab5451401d16a225"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6510/magpie-cli-darwin-amd64"
      sha256 "df40c38ab6bfb760ad1cd97a9ab7f50fa73c8601280a1fb85d14fdcf595aa877"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6510/magpie-cli-linux-arm64"
      sha256 "c10f81422cc49a8dd11927cb6328a6a3e7f91933b56a2a86be4f4293007ffa70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6510/magpie-cli-linux-amd64"
      sha256 "0d117891a0ec31c548d422059f433079e0e659c6e8f59c57b0ae9ab90fd3fb1f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
