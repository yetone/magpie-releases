class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7821/magpie-cli-darwin-arm64"
      sha256 "2f72e0f92064a8520dcddcc1ec6edbcbce7bba7d75a2b99454fe6c6250cce38a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7821/magpie-cli-darwin-amd64"
      sha256 "de3ead4df8207326affa0fc7e639251ff7eb7d33ca9762f0c6d64e7adb1407b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7821/magpie-cli-linux-arm64"
      sha256 "fa987a9c08be337055d6618a439159035f27f0aa0b1477ca18bbe5bdcdcdad3a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7821/magpie-cli-linux-amd64"
      sha256 "a5f9fb1011cb6ea83ce0cc11d28b0b69e6b70dac211f43d930e7555925e555c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
