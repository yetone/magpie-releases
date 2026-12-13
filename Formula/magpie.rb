class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6409/magpie-cli-darwin-arm64"
      sha256 "de84cd1fbb262b919d229112792385b10bcf3668819731f9b58879376098cbca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6409/magpie-cli-darwin-amd64"
      sha256 "68a59ca1bc17b44d1e84c0e547a102c407a4badc7e746cbd9ebb3f0a0d7e1c4f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6409/magpie-cli-linux-arm64"
      sha256 "c60b9a30127434492249095028f2f187d3c360362be8a79c43f41db308559d70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6409/magpie-cli-linux-amd64"
      sha256 "78e85185f69d41224fa40c9dca764b22cd68db9daef5a416839843415d338636"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
