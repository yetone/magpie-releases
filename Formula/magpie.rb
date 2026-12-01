class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5271/magpie-cli-darwin-arm64"
      sha256 "0d1725eeee2abd7caf882bed2de1245e42531bf9fd5d758edb9b6cd8566a29d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5271/magpie-cli-darwin-amd64"
      sha256 "dfe9afcdbdea9c134446e199f3d0f4a398e75f2ee12782a24ba282784869a4a6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5271/magpie-cli-linux-arm64"
      sha256 "8f9fec08a75553f160ebdc0ede5ca5011a61d88f4803218c643674cde1437ef8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5271/magpie-cli-linux-amd64"
      sha256 "45abf7f2377a4278adaa910cafd9de2f93efce25882520a2a21e54e692dbbf0b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
