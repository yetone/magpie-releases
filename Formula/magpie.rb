class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5509/magpie-cli-darwin-arm64"
      sha256 "b55a16365ea6edfe473a419f0f16c784c29df3f4ee5413c92019b148fd03e8f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5509/magpie-cli-darwin-amd64"
      sha256 "8d330504ae10321dcc4537749c6642ef71c6954637d8686461bda4dbfc244269"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5509/magpie-cli-linux-arm64"
      sha256 "a481772b4e6e5f54d4aabbc635817a4fa1d0e3ccb1ba1242d4fa43d92eebdcd4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5509/magpie-cli-linux-amd64"
      sha256 "3d2329182d522da710b862cfa333790610bca80b48bf58ec72f3990c4b873400"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
