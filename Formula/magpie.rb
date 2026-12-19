class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6748/magpie-cli-darwin-arm64"
      sha256 "16b894fe0dbfd7c87edf1c03880c23c39abb1ae1ee05513e0877e57b81f28052"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6748/magpie-cli-darwin-amd64"
      sha256 "50bec4f0c6cbd6fee29359fd9654f619c0c817ae2e2d2eb31b3fa29ed5715d54"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6748/magpie-cli-linux-arm64"
      sha256 "cf3a3d1cdfc411fcbf69a6b528b03d09af2b5804ac271c13a0f63e583db81330"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6748/magpie-cli-linux-amd64"
      sha256 "3cbacf8c11d15a0c89acf1d8838ee913ed8e972533f016773d979cfbd5a327d0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
