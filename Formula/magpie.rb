class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6485/magpie-cli-darwin-arm64"
      sha256 "7dff1ccdd91fc7f94573d6c77475102a84130c309253acb43746f08b1d0ea607"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6485/magpie-cli-darwin-amd64"
      sha256 "f16846d50885eefed5fba8b31b649f3c4f97d216f7e292157c2650e60dddee9e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6485/magpie-cli-linux-arm64"
      sha256 "550559a177913386d46f26f8a9d426edd3806555fb92b73fa0f43de3a4267e12"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6485/magpie-cli-linux-amd64"
      sha256 "1248a92ed4a3e935e0be7dbec8155c27575ce88748a98285a7bc57123179fc33"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
