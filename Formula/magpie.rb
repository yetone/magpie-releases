class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5815/magpie-cli-darwin-arm64"
      sha256 "4b7c11726ad7cdb920e7f9f4b7f0a93b539598d71982ba75e1c05e692293591a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5815/magpie-cli-darwin-amd64"
      sha256 "3b36c7374bf9b1d0afa4a583b4c21a4c6415f3b1ba1591e2f209c1713fd0eb03"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5815/magpie-cli-linux-arm64"
      sha256 "c2da918b7276ac5a7e46b72eee3fe099bfb8d157294912dcf6545cb23c915501"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5815/magpie-cli-linux-amd64"
      sha256 "14d74d4a6cbbe9dfc52b781bf6efea234dd01cd2bd6d75e49785bf9631e591b0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
