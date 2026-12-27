class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7891/magpie-cli-darwin-arm64"
      sha256 "1ac7f3189b065940c5294141a5ae651a2f76f4baee5ccaa7f0056d7208dd591a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7891/magpie-cli-darwin-amd64"
      sha256 "74c55cf2852f59f78710574173245c457459381b0db75bfe4c0a37c6b4b79818"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7891/magpie-cli-linux-arm64"
      sha256 "59f2aefdaa34cc2df5074a5531a26e13e5ce37135fe1f200edf3a70cbe4f134f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7891/magpie-cli-linux-amd64"
      sha256 "c97fad3fb36ea840f697dbbeb1d29614c5d6d68ac025370c4a3fad1d4bf68ce0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
