class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8135/magpie-cli-darwin-arm64"
      sha256 "49e1afc32818ee0b337512df9e0520379c8a63dcf594bddb40423bda0e0103c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8135/magpie-cli-darwin-amd64"
      sha256 "0b1524ffdc221ef4dfcd04f7e4b20ea1e9e6f9c4121e6c32f1898eaa5e4e06cd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8135/magpie-cli-linux-arm64"
      sha256 "d42af3290e20e4f0370c1fb601e8a675788e2feaeb783ad2a02ea3872c3a6957"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8135/magpie-cli-linux-amd64"
      sha256 "97c08b130886282fadabf94a3cf00c333d872fb8e2ca78dd127851f897f882c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
