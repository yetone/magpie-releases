class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7054/magpie-cli-darwin-arm64"
      sha256 "fd4f3b7387827884c4fbf2b96f985960340a2d2b912b36719200afc04d041d7d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7054/magpie-cli-darwin-amd64"
      sha256 "57ccfde4581aa66ecc0cc3b362bf3417d60c973ca384a55d6e5c188ecee0ff2b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7054/magpie-cli-linux-arm64"
      sha256 "d31c5ec6e656f05c0368db6023ac61ba66c18dde27ca0adff5bf07c8cac36777"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7054/magpie-cli-linux-amd64"
      sha256 "35824e29396ddd7e778355e06684dac091c1df8748d90bdf147ce276cf680f52"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
