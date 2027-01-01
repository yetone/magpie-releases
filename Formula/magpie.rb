class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8227/magpie-cli-darwin-arm64"
      sha256 "cc8fe2e0711db8714a0afd9eaed6ac2f1b07bd1af1bfb996f57215f22046072f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8227/magpie-cli-darwin-amd64"
      sha256 "dc3eef128c2bcb54e4d83f0a7f423ba944ebd328a43a90405b1f6579c7958ee2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8227/magpie-cli-linux-arm64"
      sha256 "d5ed0d02161e645d279506f0a450c70b4b8074506565e3a0b7733776dcba8ec1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8227/magpie-cli-linux-amd64"
      sha256 "4461a252757235d0230e9d23cc00643543a7c691c4d91dccf52d505db930e857"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
