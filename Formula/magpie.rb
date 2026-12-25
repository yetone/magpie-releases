class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7645/magpie-cli-darwin-arm64"
      sha256 "d1f978978a83975577933f350aeac49dd33c92d09b703ba017b2a2f73f48d9d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7645/magpie-cli-darwin-amd64"
      sha256 "bfa220ef45758a2ef972a1dae17df417b5bf3974f48ee8c2830955647bb76352"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7645/magpie-cli-linux-arm64"
      sha256 "8a8bc2b3d7306e6a89c0318c93fdbf6597169841e1f8d6dc5d574640de6a6a63"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7645/magpie-cli-linux-amd64"
      sha256 "a42fe6cff48b5d7ed364e77bbfaf4b21826c6623f16aeb3a7cb76c462bceedff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
