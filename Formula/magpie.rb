class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5159/magpie-cli-darwin-arm64"
      sha256 "d65577e0d95360b06b7ad9c1612c82803cd63fa3d42208b04d8b6e542673f58f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5159/magpie-cli-darwin-amd64"
      sha256 "dbf1abc1bcbfaafb01d95ca50fd8b5eff3a1ef8367b178cdf9266d7339c65070"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5159/magpie-cli-linux-arm64"
      sha256 "8a42209dc1e4c23d3fcacc62c8de150734122bdd11836bf908764d85ccbc716e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5159/magpie-cli-linux-amd64"
      sha256 "b02bc3ab635ab4f91603b2a98e30648e8ba884e6684fb6c4c89413b015a683f4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
