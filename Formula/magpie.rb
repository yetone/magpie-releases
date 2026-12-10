class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6088/magpie-cli-darwin-arm64"
      sha256 "193fb6051a4f34dd970cc61097145b8872d682d267f8f13c0b6f03aa2095c48f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6088/magpie-cli-darwin-amd64"
      sha256 "dad88f0c5b5dd073fcd22a8fa3d8057bf1bea409b7813470d216164f5010ffd8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6088/magpie-cli-linux-arm64"
      sha256 "b366fc3be186b05fa2c197fd81f04686c61a2f4c625960b44bbcd371db2b8123"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6088/magpie-cli-linux-amd64"
      sha256 "5133ec583494964f9bf86a01571aeecad09dc398fb201847e968287026a67330"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
