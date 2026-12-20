class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6987/magpie-cli-darwin-arm64"
      sha256 "8e5cdc8b0b4e2bb8974dff207c81b7a2ce7c2fba34142f488245fc9623954048"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6987/magpie-cli-darwin-amd64"
      sha256 "1b28b344bec663802a42a84f50d5f31afe9c3c77e732f41582f0215b0d87c11b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6987/magpie-cli-linux-arm64"
      sha256 "e9c93d7d42a05c7c5b32b6b8eb91612bb5bfa84808656617a0279ccd2f21a8d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6987/magpie-cli-linux-amd64"
      sha256 "25330ef91e394ad761060706a7cc09e7ca83b3c4770c7ff888a8287be628966e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
