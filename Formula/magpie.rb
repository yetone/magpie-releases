class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7762/magpie-cli-darwin-arm64"
      sha256 "22c055316222f00d01c9a1206e31f2ba73c5fbc8bf24f3f6e8a6e5c028aee8df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7762/magpie-cli-darwin-amd64"
      sha256 "e8a6e698016c84061b086597add6123eba078ab577eddc837127b9730f5fe7da"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7762/magpie-cli-linux-arm64"
      sha256 "56d83b6aff5a550338c424f546acd9c9ffb5044702abdcbe7fecc4a284df8fcf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7762/magpie-cli-linux-amd64"
      sha256 "c68bad68ab3aabb805628d1209d68d9b5355b0ffcf6c49dfb3e0b29d4640acad"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
