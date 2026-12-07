class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5870/magpie-cli-darwin-arm64"
      sha256 "f2596f5a94b90b6d9bf991d1fda2d192a1d931493d460752052de8eb479cd128"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5870/magpie-cli-darwin-amd64"
      sha256 "4703ab7450d2bca806c904e306a0516e70fc442db67c8d2eca4367cb9881302f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5870/magpie-cli-linux-arm64"
      sha256 "0b8dc397b89f3c2cbdb400c90e9a3581a73986423ef3c4cb2fe208404280091f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5870/magpie-cli-linux-amd64"
      sha256 "4cb80861f48a1624144b516795753b1a9129edba6b2dae32d270780c0d594c3e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
