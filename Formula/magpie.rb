class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8057/magpie-cli-darwin-arm64"
      sha256 "973b33c3b1de2f6138548e69864a88b55a0bc2b8af361fc1d9ba735e29542ec1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8057/magpie-cli-darwin-amd64"
      sha256 "f54d78a752be741ab55a6bdd4490698308a6fdf84554e0fb6165d9b8f5ea3fd3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8057/magpie-cli-linux-arm64"
      sha256 "18e2e351632f89d7b2aae6895ab7970c5a30d830028e81e83a87ea5d429bb516"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8057/magpie-cli-linux-amd64"
      sha256 "4cd97678fff3d77d3778cacfc2570f03621eedb9030aed1970fd29daccb34b89"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
