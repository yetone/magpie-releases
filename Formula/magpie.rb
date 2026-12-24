class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7530/magpie-cli-darwin-arm64"
      sha256 "963b2dcf5c5b4ead469fff78a2ed16f16103ca70edc43089e4c3cb59889a09b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7530/magpie-cli-darwin-amd64"
      sha256 "31594eee3f7c47ef7e58840d9835b8ff956a9cb4547afea758e40a494f1ee98e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7530/magpie-cli-linux-arm64"
      sha256 "7f71305a0e4656e59498b995eb4d3b2a2dfbc30977772ed3c946807a1f81d967"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7530/magpie-cli-linux-amd64"
      sha256 "024b73e3c927d26a70fabd8c27a9fa538973753d1f5ac1488b5a0bd420795791"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
