class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5969/magpie-cli-darwin-arm64"
      sha256 "366497ee0ac7fa8dab1da59c063acba774e8baca387107ccd4f63e3094e27e28"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5969/magpie-cli-darwin-amd64"
      sha256 "65db0ff6c8f4ab73100219ec9214aedeb551231b144202999f863623c755451e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5969/magpie-cli-linux-arm64"
      sha256 "97e9ad1833f37c8e1423fb045cf9ffb4affb510da8204bb89ba3fc37dfd0f6c5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5969/magpie-cli-linux-amd64"
      sha256 "7a6c0502f20845590923f5f66faae7aa64ed7d52605de9f5dfac58d47f4f8583"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
