class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5100/magpie-cli-darwin-arm64"
      sha256 "da77733d2b2f84b83dc2117bca859cef32f4ce6daf1ab2243890e3cf74d38b30"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5100/magpie-cli-darwin-amd64"
      sha256 "2c48ab51872fffc46e42571fb23bfc7d906065c9e7d975d27075b0e63666d921"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5100/magpie-cli-linux-arm64"
      sha256 "79fd373ad379278ceefc82d669341880481725033c123d46d2209c1076bd8288"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5100/magpie-cli-linux-amd64"
      sha256 "ba056fc3e89947170f1a6197babdd385ebbe4cc6efc6c00d3dcf87c62377fcd8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
