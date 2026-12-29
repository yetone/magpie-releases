class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7992/magpie-cli-darwin-arm64"
      sha256 "3d3e2e5c6dfe497104afab565afe70ea39c538885718e27811d09fcae308019e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7992/magpie-cli-darwin-amd64"
      sha256 "b113cdcfe3aa9c2106c5672487c728fcadba7599e998eac11aa61c9fea88b690"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7992/magpie-cli-linux-arm64"
      sha256 "28314a56bf0ab6a3c983cc8b544abd5872acc5cea62c3f82af676d4ea538c01c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7992/magpie-cli-linux-amd64"
      sha256 "296900bef957cb93f0d433280db1fafb9d3dffdf1cfa72407c7b7c4f60af5017"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
