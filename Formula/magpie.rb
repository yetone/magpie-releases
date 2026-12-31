class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8167/magpie-cli-darwin-arm64"
      sha256 "811d1cc24eba532e77e7fc309e908eeb06e62ac5e5bf6fe7ccfa3a99c5316baf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8167/magpie-cli-darwin-amd64"
      sha256 "f9c308050790e6cdb9d9956a1d95612562013b42855eea87927e4e7a5b3a3b7e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8167/magpie-cli-linux-arm64"
      sha256 "faaecde1fec9b7eae879b9b171e4a514136c9906b6a309cf8e5563bd8aada85c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8167/magpie-cli-linux-amd64"
      sha256 "d28c7c295a725c975f08002a391ad3d1a80d4aa715c20f96e33f018ee99ebeb3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
