class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7357/magpie-cli-darwin-arm64"
      sha256 "1ff23c40fddb95b1332dbaeb3f3b39ecf18f9017c7fe7032e62b992a3d35596a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7357/magpie-cli-darwin-amd64"
      sha256 "e405e6234c341bd2eeee41772390ebb2ee63eba6258c5c895e20ee8e3f7b0427"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7357/magpie-cli-linux-arm64"
      sha256 "98acbea3636f6544cb4738fd3920a13f6d79ad0feb0564c7bcf3ebb484c5b1f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7357/magpie-cli-linux-amd64"
      sha256 "2e033c4d83d3974a67e82037b7cc31dec8708121cf6637eb3de2dd36d840bf6a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
