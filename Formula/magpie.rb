class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6224/magpie-cli-darwin-arm64"
      sha256 "9c68696f1be799ffd20db19cc38da082158193b7e0560038de5feb3e3ce96aad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6224/magpie-cli-darwin-amd64"
      sha256 "811b98dd3fef1b51da5a1fcba2f3d7b313e35b7f39fd8f0512d839df65f8f5f6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6224/magpie-cli-linux-arm64"
      sha256 "d39d44e18f9428272eb26189be762f1e3d3978115284c6ed37d2195128bbee20"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6224/magpie-cli-linux-amd64"
      sha256 "334793df2a86b5ee7e98199a3c65c3dbec6dcd24666d9270a2937c6729e79939"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
