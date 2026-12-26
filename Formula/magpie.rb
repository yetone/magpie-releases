class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7765/magpie-cli-darwin-arm64"
      sha256 "6c57d6e51bf495935eb75d7690e9af3b8b7785a131ab82a4e921a96f3c0fb271"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7765/magpie-cli-darwin-amd64"
      sha256 "2d43bc96a91bf4454bb7522236d5224baf75a7e023be77f2d7490c69515a582f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7765/magpie-cli-linux-arm64"
      sha256 "ae3b58de3dc21b185a181dded2a659f1ca64eec337bdd3ea43b44e3bb122f532"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7765/magpie-cli-linux-amd64"
      sha256 "d877ca2ea619913285ac53cfec0c769f62dd97791ae7ee849e5feabad6f55d21"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
