class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5884/magpie-cli-darwin-arm64"
      sha256 "07e0735c0a59b5bdfe159e9ac4111f475225d0adb2dbd4eceb588eadf495a4e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5884/magpie-cli-darwin-amd64"
      sha256 "ef2dcd3104c9ac7cf5d7f4f5b135875e6bc1d35e881ad8e1b5f416a23dbe71b5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5884/magpie-cli-linux-arm64"
      sha256 "5fbbf2ff75a26aeedb1fb76a70a3f029f15b0090ad18acd0bdb28e3f7709cde4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5884/magpie-cli-linux-amd64"
      sha256 "ba86805b582bb8a76b57fcf09e19b5a38e305112d8b6608b3145f73ea7fc34d3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
