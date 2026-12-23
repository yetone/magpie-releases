class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7166/magpie-cli-darwin-arm64"
      sha256 "8f3a912bfa58aca7c67478a9ec36caade9ca130478eb0b0e2045424cd302b7d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7166/magpie-cli-darwin-amd64"
      sha256 "2773385b436f9c60ba14d3d9063c8b05cfde6ffdc153c6bc8f3a59deef2e8639"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7166/magpie-cli-linux-arm64"
      sha256 "4a3cd91474c54f7ba4097a1e997e5bd6709ba67c0e696635d0a6d6094513d4d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7166/magpie-cli-linux-amd64"
      sha256 "bf60d43d74274bc71d5754b7e7abb00349338d94ff0526e14fa80d15e90dd964"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
