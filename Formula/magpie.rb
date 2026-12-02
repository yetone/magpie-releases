class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5391/magpie-cli-darwin-arm64"
      sha256 "dceb71774618efb700a99d767fa0180d367051f0c6769cd3cfb561410f7741d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5391/magpie-cli-darwin-amd64"
      sha256 "ac056ca66124d5e2e0e4a9cc032157860f637b04b0b38a6a694d1bcb7ab28b64"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5391/magpie-cli-linux-arm64"
      sha256 "9aca2bf7916d8269cd4033f67848eb405bf53ab4fdd1b3b30b5cf2eaf72443e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5391/magpie-cli-linux-amd64"
      sha256 "94ab6a8ffc3fa90369c3ba8ce1f251eb0284c9fd5980cd18f8822e92827912f1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
