class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5528/magpie-cli-darwin-arm64"
      sha256 "8bf4cc9525eb1c6ff1f7b10cceefff012ec9d2a2bcaffd6302e79bc716d99303"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5528/magpie-cli-darwin-amd64"
      sha256 "28922e429ca0378df76bfb231098d0ffbe6e303ce81b768d65aee429a51df4e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5528/magpie-cli-linux-arm64"
      sha256 "7cde3c903af6ecaee004bf2a28e2b788ebac9c7811eac95a1540f8d513a5b7d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5528/magpie-cli-linux-amd64"
      sha256 "040c4740944432bbab92f77dec5829c59e938527b2210c5bcc568de98cbe1d9e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
