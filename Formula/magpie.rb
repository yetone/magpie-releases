class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6890/magpie-cli-darwin-arm64"
      sha256 "0bc4c3e101792ba130d34c83bae3193a5f297f25756314afdc59af8767b4c1f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6890/magpie-cli-darwin-amd64"
      sha256 "430c4f4eb65a488ef2a6810375565459c0d0ec58d7b511a112bbba3b3b9f1cf4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6890/magpie-cli-linux-arm64"
      sha256 "19d1664be843d67327be6174c14c64f6d026df7f95d8b40f9dc74ae053762265"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6890/magpie-cli-linux-amd64"
      sha256 "0eec81ad25b63ac76a5dbdfba07056ce4cbe5bead3b9854b591a7ec3d408ec4c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
