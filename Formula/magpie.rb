class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6320/magpie-cli-darwin-arm64"
      sha256 "c79ab3162484d5d8a27cd91575ef705c84868bc7ad514d3127c3299f2c2f8373"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6320/magpie-cli-darwin-amd64"
      sha256 "9b8a427bd48dc026e980e184faf1337825d0749d605b85c9b84cc59502859720"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6320/magpie-cli-linux-arm64"
      sha256 "56b48fd0bd574901e672dae73663be33623498f8e8477e8279261886f0cd4e07"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6320/magpie-cli-linux-amd64"
      sha256 "3d95b715a597851412ce7b4b92d9ad6af5543fbb2645e45b9167fe3c682a20eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
