class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7660/magpie-cli-darwin-arm64"
      sha256 "6c8ed53bc5e5d1596d3749ea19fc6a46c1566bcafbeb5812c0514c8ea828f771"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7660/magpie-cli-darwin-amd64"
      sha256 "64e7e82ea52cb78833669befac7455fbe9225fa3fda992bb7c2429727c614e1e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7660/magpie-cli-linux-arm64"
      sha256 "7225fe76a0205ba4d48ac6fbdda600916e1a6730e6cb256368a808e0048c71d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7660/magpie-cli-linux-amd64"
      sha256 "0a3dda410227f9b5901f3abfe7f5fe9c217ca2a5ca79abd73fc253e17918be84"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
