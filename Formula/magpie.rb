class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5911/magpie-cli-darwin-arm64"
      sha256 "0f0c8849440427af0e673a64b2375881ade8b762b6edef49a89bbce140f97c3d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5911/magpie-cli-darwin-amd64"
      sha256 "334a28033f7066ee2d5a731592d99405742f6055a12d4cc78f0f1deee64b7a76"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5911/magpie-cli-linux-arm64"
      sha256 "a69a55dd3717d7b8f6c5f3b21b33d648c01ac6797f2736371716c645d8b9d455"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5911/magpie-cli-linux-amd64"
      sha256 "bdb8820a29f7bcc7c076a77a8e12892ad3af6843ad425bdb40e893ebb8161aff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
