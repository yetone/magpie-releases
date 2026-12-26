class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7720/magpie-cli-darwin-arm64"
      sha256 "248dde021c848738e869c865e25845999b170b34b97fbab8c8929aacdbc2e5b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7720/magpie-cli-darwin-amd64"
      sha256 "cd5667780ac9c5d8d01bd4f9f5f4e641bb88ad4261f32e483ff80c86c3e439a8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7720/magpie-cli-linux-arm64"
      sha256 "cb7d63e96a4ab67632f31992f5fbc34ad4c06c698dcbaa0d1b18e002d31dc770"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7720/magpie-cli-linux-amd64"
      sha256 "67cde04758728edb1efea31edcd0b5f3c46264160f02807d7bc6c2f4ac11aed2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
