class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6928/magpie-cli-darwin-arm64"
      sha256 "de788c82e39f6cbdae52acbd0c359953059bd6e90923e00aba2aa0e656d0119b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6928/magpie-cli-darwin-amd64"
      sha256 "20aadbecf32c63ea22914f581f0ae263377722033d451ca4245bb5269ee806a0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6928/magpie-cli-linux-arm64"
      sha256 "5251b21f24633f969ab54c147624e2690676fb2df31e6f877479456c7e9f3452"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6928/magpie-cli-linux-amd64"
      sha256 "3dfe9cb00d417ca02b4cd84abcc9d197a2a4d679f538af95c149fac6b0923139"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
