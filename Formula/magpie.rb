class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6881/magpie-cli-darwin-arm64"
      sha256 "d0aaa2b2f0bb9fbd6027001f9adb87d6667c7fe0409e63cd54da1bd883330c05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6881/magpie-cli-darwin-amd64"
      sha256 "ee92f1e80f034de1875d87a2f1334c443bc00e4bb9682328a3a6e6952214e80b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6881/magpie-cli-linux-arm64"
      sha256 "ec1bee194ee634da7866205326dd8e948b6c0e5be279bb55469a6af60c0603fa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6881/magpie-cli-linux-amd64"
      sha256 "f1ef1f598764989ab0524ea7bad9ee6006f6dd463113a8bb915b1dc2bad6f75b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
