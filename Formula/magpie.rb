class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5536/magpie-cli-darwin-arm64"
      sha256 "b72b25e01408e25fe6263ebb401b4455f0361b1074c08c8e2e13a939c6df07c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5536/magpie-cli-darwin-amd64"
      sha256 "794759ac416f63c97dc217f13698b4873508bbc6a69e540f875d3be843dfb2db"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5536/magpie-cli-linux-arm64"
      sha256 "0dbd5268eac5a26a0224d91acd1df147f080bd7f2f0b29feff77714d167543f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5536/magpie-cli-linux-amd64"
      sha256 "3e8f4561856826059c791dc53cdc57eb75eba86c0e09cd472eea922259132207"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
