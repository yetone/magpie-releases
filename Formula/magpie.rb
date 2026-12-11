class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6246/magpie-cli-darwin-arm64"
      sha256 "43357957c545c00b115990fcf285404cb3561e5d94f30e1540430c5590da89c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6246/magpie-cli-darwin-amd64"
      sha256 "b1bc3b82ff8d0d34498c0328adb4c156cd1979fa66d831bb173d8ad56948ca93"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6246/magpie-cli-linux-arm64"
      sha256 "5297b7d9df5e965b570b1fc329db98a528427beba5e5ea1eda03a8f7020d1b56"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6246/magpie-cli-linux-amd64"
      sha256 "a6b9e56dc5cdf2e7f4cddeb0b39f95a2b8f2e846f880c354c382d897a6e6a713"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
