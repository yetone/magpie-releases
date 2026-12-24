class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7337/magpie-cli-darwin-arm64"
      sha256 "97cc6cfe3a2c3cff9c6d54c50f9d425b32db6851a16079f0a39e8b7e14cd7409"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7337/magpie-cli-darwin-amd64"
      sha256 "e1b1bb4590f2b96608e68fb777c3cab41b291278caeb87ac90b4a1ac186aa61c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7337/magpie-cli-linux-arm64"
      sha256 "2ee6894397e67fb61175eb114b16b92830636b34716f61fc2a34d9e8fc57393f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7337/magpie-cli-linux-amd64"
      sha256 "9a9796e0683a4f2be7b5af58b8f12278415a9cf33c238da475222b753d60e6f1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
