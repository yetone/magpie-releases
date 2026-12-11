class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6233/magpie-cli-darwin-arm64"
      sha256 "b1baa2558db547d907df16e658173b1c6a06c15927b40bbff54d11796a066a21"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6233/magpie-cli-darwin-amd64"
      sha256 "033b82702177f21ebb9c4013e244d394f360ae9bd8c1a5279bfd192dbea759ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6233/magpie-cli-linux-arm64"
      sha256 "1a00e542a0e79426b6100d62dc887cc24c84d0bf941426dd21abeaeb0e4be7b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6233/magpie-cli-linux-amd64"
      sha256 "fe16f22938d8b3d469e511c54a4ab463dcf074e3dca1daceae62a03324086ee4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
