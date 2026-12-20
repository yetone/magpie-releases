class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6891/magpie-cli-darwin-arm64"
      sha256 "b0a18d775292e31ac69d9aaf922d6a0240664f47e563d87315c7c277b1ea7627"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6891/magpie-cli-darwin-amd64"
      sha256 "f0de3cd4a8d81c1585d899c9ab8a7a1dc6c7eb5c588acc0a702901e9d67827e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6891/magpie-cli-linux-arm64"
      sha256 "4136e3b114b274bcb5c28d0d643a1b6571ae5416a382caf23aad4bf782398a74"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6891/magpie-cli-linux-amd64"
      sha256 "51361cda8692dc5fda339cbe7015558e9125119683b80e816434ca1e65944fc9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
