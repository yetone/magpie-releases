class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5546/magpie-cli-darwin-arm64"
      sha256 "f286b82397ef60615d867765c9f3cb800133fadb481478121dd6298ea25f5a10"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5546/magpie-cli-darwin-amd64"
      sha256 "fc028635720bb63f55fc222a3dd4efbf60a5d7aba8d2492c78885205b7a4fa86"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5546/magpie-cli-linux-arm64"
      sha256 "9ad1d66b2c53e0c1941f6dbc2724397360b12208a531432e87c022f331b0fdd5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5546/magpie-cli-linux-amd64"
      sha256 "ab15c761d19bdf62d1beeafd7159eb07109b4decd46f7a782ef5904fa122d0b6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
