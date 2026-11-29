class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5102/magpie-cli-darwin-arm64"
      sha256 "160a8bb975de1ae9edc5d584147f687c078c12fd70a81842d2e02ec7fa37d32f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5102/magpie-cli-darwin-amd64"
      sha256 "d4556823438ee6cc9389bc58ef640bea0d5e6c1a712fc8246e1d9ff09c47f618"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5102/magpie-cli-linux-arm64"
      sha256 "f6b2a045c2370082973ac019aafb69a111e4da677642f9194b6b65e2d355bbed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5102/magpie-cli-linux-amd64"
      sha256 "114249e0b6118123480ccb32aa3ea2ca4208b3cccd1c67d4436b2834bb96c342"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
