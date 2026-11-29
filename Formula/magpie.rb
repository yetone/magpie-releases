class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5111/magpie-cli-darwin-arm64"
      sha256 "307b9c8e83288d778931d1a242db186a2e79331fd0d743674afe911f789eec52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5111/magpie-cli-darwin-amd64"
      sha256 "cab8436def2b2bca9869eb5feb61e94fc6f9c1c760c2e67aa904038583cf8cc7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5111/magpie-cli-linux-arm64"
      sha256 "75297c5905fddba193c57f9094d4c1fa678132faa53c5faafb7716852d586b7e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5111/magpie-cli-linux-amd64"
      sha256 "f30e173eb5e57c4638ce02dc7a12d429ba319130ec405b5cdfa45e9eec84da35"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
