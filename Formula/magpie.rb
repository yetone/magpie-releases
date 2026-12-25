class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7543/magpie-cli-darwin-arm64"
      sha256 "3d91692bd8234e61cff0b8e5afcbc9e895dc7231f7c503b434865bad4e973fde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7543/magpie-cli-darwin-amd64"
      sha256 "4791246eb1c94b6efbc699f51acee4b4b6fd5eb36e4608358a31a2d972d5ce2f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7543/magpie-cli-linux-arm64"
      sha256 "c4950239ff56d86968d7bbbb0c270bb427a1b5374dd327ae4c8534d179073737"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7543/magpie-cli-linux-amd64"
      sha256 "53c786f5873b8e5c30e31811dd3eb2a4dfd09858270399a7c2d11eb9957f489f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
