class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5822/magpie-cli-darwin-arm64"
      sha256 "98edd56f5fa0d783a4f98eab9d06a8a10b0577901e4760f61890a6d7a66f2ecc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5822/magpie-cli-darwin-amd64"
      sha256 "cff7cb178ea8e32a40e1bf65e813bbdb36d11b6b059538225af279dcf68c1fef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5822/magpie-cli-linux-arm64"
      sha256 "0cc4e7bd640baade3f5eab5ff65b59498e62782bdef9bef3f0b71e7b7f1ecc93"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5822/magpie-cli-linux-amd64"
      sha256 "4a2107bfa411fbe6a49e6aaf30ddc0fa416d31110a4771ce007629ae6db5650d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
