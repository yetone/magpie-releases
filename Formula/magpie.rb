class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5915/magpie-cli-darwin-arm64"
      sha256 "50cb3ca94d918d0ccda91150d3686ec17bdd912430e8ae17679afd6c8eec1454"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5915/magpie-cli-darwin-amd64"
      sha256 "571eb6642c6934d77da37a0e9c49eb32461849eb9f81eb08e2576f5125fb13ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5915/magpie-cli-linux-arm64"
      sha256 "9f778f96b7cebf7ad5b22fe98c6083aa4e2228f55130448d6df2c780e5ef2b45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5915/magpie-cli-linux-amd64"
      sha256 "69a1974c1cd05c84f77de9a08a2246e14de43c5e099b47f8989426da50c2826f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
