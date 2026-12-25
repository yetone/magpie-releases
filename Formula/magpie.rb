class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7644/magpie-cli-darwin-arm64"
      sha256 "09e9fc17e4490937632d2ca52e8c2aa20fac56ff6f3c66899609e19e19891661"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7644/magpie-cli-darwin-amd64"
      sha256 "4843e503a4df852f3b90c10cce4af87f1b60ec51f5e4862e65aac7ae46e57716"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7644/magpie-cli-linux-arm64"
      sha256 "461a0ad53a6455ab34747d5ec110a3a2978dbb9b4c66c3dfa735df77b1b2c4d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7644/magpie-cli-linux-amd64"
      sha256 "45d69645b480ac4027884314ecb70a1594f167070c3479b0aa5fac5e73051778"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
