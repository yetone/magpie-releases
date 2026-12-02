class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5331/magpie-cli-darwin-arm64"
      sha256 "ee7682faaab910d081fc7803d2982ccb2e6f10d2d977a73b9d36fc6bd5b840a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5331/magpie-cli-darwin-amd64"
      sha256 "b7746fc8d9d9fa547b3ec39bf80fef3e30cb046f54788924f1b8152055431cfd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5331/magpie-cli-linux-arm64"
      sha256 "3e274b71ee900d48ef8ac80bc863b5f81046b35e2e8e479d3dd9d2911f6d633c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5331/magpie-cli-linux-amd64"
      sha256 "194ba04f62857be8e99a67803e2365f7782d8b6864aa7ff08e39d19fe23beac9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
