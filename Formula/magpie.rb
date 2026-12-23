class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7238/magpie-cli-darwin-arm64"
      sha256 "769d9a23f0da1239d6512e91a120ac91cb257be1957a3f3fe09439c2d3edd116"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7238/magpie-cli-darwin-amd64"
      sha256 "cce6c12b7885a5c14d2cfdc30099770507c95942c816acfd63399fbbb0a0df9b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7238/magpie-cli-linux-arm64"
      sha256 "bd0ed54da6e463f26c6bbb8c63499711ff05806162592a5286fed70dba769649"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7238/magpie-cli-linux-amd64"
      sha256 "08defe4441090935e6aa4b80e1d9f1ebcd09f3f8e73b6ecdde165d909a5b9bc8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
