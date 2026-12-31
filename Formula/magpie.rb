class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8098/magpie-cli-darwin-arm64"
      sha256 "6818ed88646a22e6f72bb4c7c3c2fb3d04a09a0dd09c174d8812803344b87704"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8098/magpie-cli-darwin-amd64"
      sha256 "672db8237a525496f570a97e3301d88592128a0b7870d98105025fd1effb74fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8098/magpie-cli-linux-arm64"
      sha256 "d000a764ccb399b8fe32735f3ca10362a6553442b18bec0334e7e7570cb05c65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8098/magpie-cli-linux-amd64"
      sha256 "adf7a3cc1c07f465a8a248dfcd7154da18247f0fc4b2f51859b3cd81486aa31a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
