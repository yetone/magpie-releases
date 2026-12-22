class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7086/magpie-cli-darwin-arm64"
      sha256 "f7dd87e8e6e38ab8781eae5f75c6b6d3a1844d2df27d5def7da975867ddaa0cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7086/magpie-cli-darwin-amd64"
      sha256 "7851fce70a17e0ebf45df0728242d291a124bddc478f866b70270461a9ea8dba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7086/magpie-cli-linux-arm64"
      sha256 "453de18db90b52f55580ee75c1ca05617209f92930c53826a74935ff13c95cf3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7086/magpie-cli-linux-amd64"
      sha256 "b32a17098ed6c6085ff19e763481afc21a2232639707903d819afb7036a5134d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
