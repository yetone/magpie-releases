class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5605/magpie-cli-darwin-arm64"
      sha256 "0169d07ab3a8571ebdbc9afcbc6030dd1e570a4a1a6ee8f3cc59ae4f072dca21"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5605/magpie-cli-darwin-amd64"
      sha256 "665ead3094ebdb497028852a0ea8ed09954fe9425817db2f66eb8b3f01db47d9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5605/magpie-cli-linux-arm64"
      sha256 "fc8de977fa4f543e6e3d37188af7a2fd9cfa37b66ced2c1b3737589c13a781cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5605/magpie-cli-linux-amd64"
      sha256 "654227feaee4224d52b442ab66495f20015f0ca6030edb66a346f488f81da562"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
