class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7703/magpie-cli-darwin-arm64"
      sha256 "7d3b586067638ad15cf2eab611e37789b9fa39896771ab253f7b56b84ba95a45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7703/magpie-cli-darwin-amd64"
      sha256 "eff863d9da704ca7ff32f9fd88f766e0d3196053a2911f1c71a61ed59a443e4d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7703/magpie-cli-linux-arm64"
      sha256 "8fc45ff1d32d41af047ad15c49560667819688020f8b2cd9210341b8898caacf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7703/magpie-cli-linux-amd64"
      sha256 "7799a92814e69683ec8187b61e5f201bcebd69ba334a187a0ae68027eaea51d4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
