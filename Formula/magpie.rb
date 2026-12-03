class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5453/magpie-cli-darwin-arm64"
      sha256 "29bcdb58b86abcea4db4892c8e1d395aba42a5d2a1aca2e16a9dea93d41065f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5453/magpie-cli-darwin-amd64"
      sha256 "54e0ec34c068d926f7fc3838e55fd152ddbd807c426ad1d94f1aac913b3a1067"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5453/magpie-cli-linux-arm64"
      sha256 "affbd410a6feb29a3e8e26ce7a150c3267208cf7d00803c1f64694ef68533965"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5453/magpie-cli-linux-amd64"
      sha256 "4143865f32a639d73721c0a754a67d92a63794ef2a93db8e4a87f6ffc6a370d5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
