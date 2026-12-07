class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5868/magpie-cli-darwin-arm64"
      sha256 "a395851af0bbc4152067089ca0f6c101d7b8813b557229c414b57a02c0edbfa4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5868/magpie-cli-darwin-amd64"
      sha256 "f4d3bf7ad03daa3f71961897aa061d0013a975fb0dfdb6d3636dfcca2a4b2e9a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5868/magpie-cli-linux-arm64"
      sha256 "de48bae3542fa8f45a501de9acc793746d7c8cc396fc5f7f2375498131e6ade7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5868/magpie-cli-linux-amd64"
      sha256 "a1655e4886024af0c8862df7bcc396b75626f2ef18d54d5f828f69466c4ab174"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
