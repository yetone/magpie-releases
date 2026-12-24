class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7525/magpie-cli-darwin-arm64"
      sha256 "108e613e9e2daaae588424dcc010f59acd15dfc19af35f633f5d137e0068c3c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7525/magpie-cli-darwin-amd64"
      sha256 "75ba25474a9b31eec977acbfdb9e90291ceab67b707fc0ff226848468c00192a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7525/magpie-cli-linux-arm64"
      sha256 "41ef10d3effd71ce5fee335ea520ef5a87fe9ac4b1b04d10a20a2b6b45da708a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7525/magpie-cli-linux-amd64"
      sha256 "d176dbaac0129ad17e989f827751f4eb2535f044d49c4fea1b46c7f2d9d9de5d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
