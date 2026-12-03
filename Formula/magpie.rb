class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5501/magpie-cli-darwin-arm64"
      sha256 "cc8c50e34d600f4ca7f0ad5fa7d39c5ba775a5c4ffaa5cc6a2e7370830f950f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5501/magpie-cli-darwin-amd64"
      sha256 "58360f38d0618feb160379d274262e8868a0254cb6ced14d119efd0d1a2c1e74"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5501/magpie-cli-linux-arm64"
      sha256 "9d370226935538cca32594fcb189c63bd4bf5924af768f14762c03c9c759c16d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5501/magpie-cli-linux-amd64"
      sha256 "78cb7f9c94b5ed6311987520d4d9fb94b74c16c47e6f7809b5da2f8b756b2500"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
