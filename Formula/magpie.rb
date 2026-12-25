class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7670/magpie-cli-darwin-arm64"
      sha256 "108abe3f44e50db0663122f8881ddaef7943c919c013747d4288af07d281cfd4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7670/magpie-cli-darwin-amd64"
      sha256 "a92a1f29b98a8d38fa26f59a241fe7a9ad0d874bf0b0714aca1cd952adc90c5e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7670/magpie-cli-linux-arm64"
      sha256 "abf10b27f3f09ab8578b1e4d6161a185870a85fe2f2e9ba4562181a191eaf0df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7670/magpie-cli-linux-amd64"
      sha256 "a99442e94c2acc1414eb81e246c51b1fadeae69329bb9d96f13fba2d18223d81"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
