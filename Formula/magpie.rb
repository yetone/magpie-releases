class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7497/magpie-cli-darwin-arm64"
      sha256 "185af37d1efd932256937af99ef224bce4fea9147f5976ba667f8796ede353ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7497/magpie-cli-darwin-amd64"
      sha256 "1d76284744d669b7c035a2485ffe2713bd39b7c92d4130914942748214782970"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7497/magpie-cli-linux-arm64"
      sha256 "d2a2c0214ee7eb99f043edc14f88dc67f7aa2780af0e352cc0befb178ac13d09"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7497/magpie-cli-linux-amd64"
      sha256 "cc6b1f8ce7dd69c80fb283ae15f7eb50d1f78f16feedf06004c6c89842eb5437"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
