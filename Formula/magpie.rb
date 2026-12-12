class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6305/magpie-cli-darwin-arm64"
      sha256 "eda48004fb8c7bd87b8f4b9263f682e186681744d5908c47ddc0ccbf051f46bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6305/magpie-cli-darwin-amd64"
      sha256 "b08ba7893d62dd432519146dd7d28b4012ecd454c6000b90e4fb53ed847a3b4e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6305/magpie-cli-linux-arm64"
      sha256 "5e070addfa6847d2e89de093ee041f3828561bce447cab249c6c9656c045b340"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6305/magpie-cli-linux-amd64"
      sha256 "2e9d71eff142ce0a8e72436e6b919ad8cb22d525921ce0ed0a96a7540ff793be"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
