class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6379/magpie-cli-darwin-arm64"
      sha256 "4a2c05bb1bf06986e24ce24dedfb35eeba756b670337a3942db8d6cae60bb096"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6379/magpie-cli-darwin-amd64"
      sha256 "f74ec87e759544df9eebb1f54a95b5e5ab25d0df625b311cabb5dd1a0a6eb7f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6379/magpie-cli-linux-arm64"
      sha256 "3e305eb8b632b0d80637a5f572b16d7e03617628bd8a8607fdcee1cb1b74a117"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6379/magpie-cli-linux-amd64"
      sha256 "e92280bdee1dae4051ce273bea753b2a5082c7b474a0607ee6e2c7fe77462206"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
