class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6885/magpie-cli-darwin-arm64"
      sha256 "49a74bf9602cba389683a7e614943a37c2a0d7a7bff6ec8b16eb16244fb04e12"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6885/magpie-cli-darwin-amd64"
      sha256 "214a1f73ff446241260ce7d7591885e6b87498e7f6141c04a317940ac7203597"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6885/magpie-cli-linux-arm64"
      sha256 "9437408536676c4d3006ed2dc703d7eecafa4a0223caf99a9bbadbc7e28790f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6885/magpie-cli-linux-amd64"
      sha256 "0f7a233e249a609e845271caf991a035da5f43b80f7d23842b6fac881a00077e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
