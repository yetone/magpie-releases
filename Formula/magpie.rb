class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5387/magpie-cli-darwin-arm64"
      sha256 "ab2325cb392090fc174a394f2a82b4aaf541c95253e3ef025134d32662f232a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5387/magpie-cli-darwin-amd64"
      sha256 "c7c91ff88db8e990997cd2877931745c588871c3124b643c041e87867eb8767d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5387/magpie-cli-linux-arm64"
      sha256 "00e168ba4555f1e3e2c921c5e8e82b4e39e2cfb286a57c71bacbbf8996598b20"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5387/magpie-cli-linux-amd64"
      sha256 "204922f77003f4fbb219f8bab44c7a259bb687e967074c6198546379ddc1ee35"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
