class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7362/magpie-cli-darwin-arm64"
      sha256 "49c540b5e6c3c25f3278662793d08c94b0de49bea69c342629b0266495b1839d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7362/magpie-cli-darwin-amd64"
      sha256 "a618605172798de83de96aff6b88e418413878dc70664a2cc0ab4c06e8031c9b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7362/magpie-cli-linux-arm64"
      sha256 "0a88b18a01d092f997aef7a2ade3c5400ad44079b3468a0e1e331cf5947b13cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7362/magpie-cli-linux-amd64"
      sha256 "a6eb29af90b8a49fcc49c039444bcdb7f43bce0a681d712cf862ff0eee9c223f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
