class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7622/magpie-cli-darwin-arm64"
      sha256 "c8ffa5cfbb9464e87065c0a2e11d171d4a9090d19a02f48dae2074899c47b34d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7622/magpie-cli-darwin-amd64"
      sha256 "8b40c498ce7c90d1fe115090eedc25acf4d35f0fdca3871f6bcbc3d4c4b5cdcd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7622/magpie-cli-linux-arm64"
      sha256 "c9acd6517abe653310d7ee7d563b3d7bf74808ffdfc4d01c01777c7b4587b970"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7622/magpie-cli-linux-amd64"
      sha256 "e482a13020367c69758b52acc239b7b12729646ed539ebf8d307cc876bc3aa93"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
