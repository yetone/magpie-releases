class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6867/magpie-cli-darwin-arm64"
      sha256 "fecb195b96d19f1c245768116fd7ee312e947b7568aa32762a2b5326b007fc23"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6867/magpie-cli-darwin-amd64"
      sha256 "24e5a06cbeebb480ac1b08d0cc71acbc995ea54de686fd7de5880cdb28ed8dbf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6867/magpie-cli-linux-arm64"
      sha256 "eb8dfa6b4c43f5f1504f239e461082ba1999c7f744a8135707feb4069ed3bea8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6867/magpie-cli-linux-amd64"
      sha256 "fb1c4e718626638aa0790c1655884ff8f2c7a51311b2a0a68b4908785dd9167f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
