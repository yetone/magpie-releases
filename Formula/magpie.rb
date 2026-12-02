class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5400/magpie-cli-darwin-arm64"
      sha256 "d8643163069d1292a90d4e00fc85ff6863e6f2360b852b06f425e078449c0c47"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5400/magpie-cli-darwin-amd64"
      sha256 "561c2facb7a13db63dd8040631379f7b9512ef127313d8f0e77c1c4a7f8254a7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5400/magpie-cli-linux-arm64"
      sha256 "385c1015c854c449fb4277d3b55cfcfbceb79d67d9faa66693430e759d6f469a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5400/magpie-cli-linux-amd64"
      sha256 "c18b1e1db5cc6e9428a2a425ec94832e996d46a21cf2fd590f7ddd471ccceeb3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
