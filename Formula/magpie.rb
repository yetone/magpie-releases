class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7212/magpie-cli-darwin-arm64"
      sha256 "42f850ad12a8207b9903646927187ee46f9925cd33f70078ccc15c1cd6358300"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7212/magpie-cli-darwin-amd64"
      sha256 "867324dd2cf5f33e989539a66ed4a4732df4d1340ca4e2724bc2ec1759aa598e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7212/magpie-cli-linux-arm64"
      sha256 "23f223514b34caa0f3cd6c10d06b9e2fd1d0689e6149dfb94cda563ed5811616"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7212/magpie-cli-linux-amd64"
      sha256 "51f72956238848b1a34cc04249501867d954a284f2b250d0c115b7896947d3cf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
