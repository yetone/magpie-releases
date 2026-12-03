class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5548/magpie-cli-darwin-arm64"
      sha256 "090949ba4f83d90e0b569a2026bfd4192aa115ec2f5654896ece6cf70db0e348"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5548/magpie-cli-darwin-amd64"
      sha256 "af148f121eb48ef099d48151c4f31833eae74e39c7ef846974ce20d02cf6ab2b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5548/magpie-cli-linux-arm64"
      sha256 "6e355b7103af5fa3e4b0ddd4c4ecc795737167cf48d1fe01d295a0640e899952"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5548/magpie-cli-linux-amd64"
      sha256 "b546dfb6ba0ce22247778a449ed999fc9fbc08d2d10a9eee7997aa27d32fd97d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
