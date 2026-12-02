class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5447/magpie-cli-darwin-arm64"
      sha256 "b16a0d481ffdafee1ceed556ecc91918afb9388905a71e85771ec47f2b2b2f11"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5447/magpie-cli-darwin-amd64"
      sha256 "738474f57b3d7376f136498d22eb07b9f8587ef4221e04f3c45b73a3140d3cf9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5447/magpie-cli-linux-arm64"
      sha256 "389d193b5fcfee5f46db710716d89005c4fe39ec5fe01a42dba3ae9e112f5504"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5447/magpie-cli-linux-amd64"
      sha256 "4a2e9f01827086677f31e08c935e4a8250f06af989bce4e14f83d304e200f0c5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
