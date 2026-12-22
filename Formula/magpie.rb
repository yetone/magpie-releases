class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7079/magpie-cli-darwin-arm64"
      sha256 "40431bb7726febe3b00e425252fdd49c051323f99dcf3e3ad7648b1a2cc1036f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7079/magpie-cli-darwin-amd64"
      sha256 "e98d7b8dd5e1ac8f5702820c79cd85dbc56c66edd1da80cc4e46e67e3f6dba9e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7079/magpie-cli-linux-arm64"
      sha256 "ee66b82e6b88879f48839d2647708d149b842dc8c2c11f28d5992f83be3cc3ac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7079/magpie-cli-linux-amd64"
      sha256 "b2d46fd21d0d25dd9cea5776c67b9e737b0163322ada9399ea3e3cada5de8011"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
