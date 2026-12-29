class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7986/magpie-cli-darwin-arm64"
      sha256 "cad68886121b1dba1962ce90a77889ac2493e49ec89ac0587937207218039214"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7986/magpie-cli-darwin-amd64"
      sha256 "4eb0e6a487f54a38367a94d8e250cbf5f844079f42bf77b155527eccfa384419"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7986/magpie-cli-linux-arm64"
      sha256 "30d97711d78b8761d20c25bd4b9df2f2202106c37c76500c0e9eb631ad18f46e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7986/magpie-cli-linux-amd64"
      sha256 "452eb1009ece3d9e12407c54edcd131f4c890ee75d40bd7c9afaab144ced455c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
