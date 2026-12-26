class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7755/magpie-cli-darwin-arm64"
      sha256 "1e449984c46293634e48b123db1dc482e239e6a680670759088bc1217d9b1690"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7755/magpie-cli-darwin-amd64"
      sha256 "09ff818ebfe74bb5a1e0c2d02bb075d4773ec6c6fe5fdca7169348e78a2e06b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7755/magpie-cli-linux-arm64"
      sha256 "572d68d4c7a7524c8c6b7fb7cb78e2c50640a899bc22ff304365e42aaa94afda"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7755/magpie-cli-linux-amd64"
      sha256 "10bd31937b696f70ffff3c1a15b4b8db068bd93f2d2bec566bab4e0b278e29b2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
