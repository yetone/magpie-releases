class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6598/magpie-cli-darwin-arm64"
      sha256 "1ddf292565f90acc6a3f00c987c0cea97c01d37402e3d5374b3abf283a64efb1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6598/magpie-cli-darwin-amd64"
      sha256 "c5c87459e30b5f3f393890a8239d05b0b10171ea960356f6b092c0868b6515ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6598/magpie-cli-linux-arm64"
      sha256 "17055f05fe97826123888a1c048e9c9ba407fb84fe84db642fb0f540eadaa818"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6598/magpie-cli-linux-amd64"
      sha256 "173c4965c6b4f14c139396b8d902e31caac2da5f729558f38e0ebeb2ecaf3dee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
