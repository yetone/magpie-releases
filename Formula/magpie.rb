class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7707/magpie-cli-darwin-arm64"
      sha256 "e1808ce03f4c68ea0c79dd2e34efaf5398955d9e062804527cc455da353cdffc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7707/magpie-cli-darwin-amd64"
      sha256 "49beef650fe787df176200ebb5c3c9207bf0e92b203e3968a8fc7c5d9083d036"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7707/magpie-cli-linux-arm64"
      sha256 "49e6d77b7d52b7201b9965f5b68d9ff34719779eb36a0a9c49f92f9fa430c40d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7707/magpie-cli-linux-amd64"
      sha256 "d440c9029350f11bf55bc7e176e7a59d5bf23df31af7421230eca03dbc3a318f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
