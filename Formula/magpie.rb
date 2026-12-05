class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5727/magpie-cli-darwin-arm64"
      sha256 "9c884889b99c50ce03b6205acdcc8557d5e77c23ee5056de0236a8c0d188481d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5727/magpie-cli-darwin-amd64"
      sha256 "15b8b6d2f5203c48ef5ea72f6b27a4d3d7738b6cc5c14db12c9bf206ca3f2915"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5727/magpie-cli-linux-arm64"
      sha256 "8342a1cabbf6772291360d4d5a84aaca0204dfd6398e0f4ba784c4459af5fafb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5727/magpie-cli-linux-amd64"
      sha256 "3bcb3dd40544eba1077e53aea602af0f164f8564773891e6b0e78e89031db21a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
