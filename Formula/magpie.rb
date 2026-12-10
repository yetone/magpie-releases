class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6106/magpie-cli-darwin-arm64"
      sha256 "2fb6d880ef722621c3a5cd18384136d4a1f115d04c94f1d3163f5f904307fcf2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6106/magpie-cli-darwin-amd64"
      sha256 "fcfb124dd0b6dc9755887e26fd920a71c5f83ac2cec8a8e0464bd8b673c57442"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6106/magpie-cli-linux-arm64"
      sha256 "dd13df12d2273e3493c036b7ba08384f874af5109678df340cae9e92f38ad6ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6106/magpie-cli-linux-amd64"
      sha256 "f0c6dbb57443a3e24ab669642694d7248afb3c3c6fb0ab9c473490186156eec9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
