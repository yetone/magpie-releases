class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7228/magpie-cli-darwin-arm64"
      sha256 "22cecff8ed9cc92eda234880bbdea41edf0a36f62c064c504150a0e9ff3bba95"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7228/magpie-cli-darwin-amd64"
      sha256 "5918980cb2923c786755c8b23c445b6ce30f12860880f218b50dba3589930a60"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7228/magpie-cli-linux-arm64"
      sha256 "dc6dea87664cb088a2ae81f7e35f4a05fbc21a9a6a2a712321b39547a845137d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7228/magpie-cli-linux-amd64"
      sha256 "bb2095d35cefbdc347890f7301d269f33f12b6f4e419680ac45f57be1e3acbc4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
