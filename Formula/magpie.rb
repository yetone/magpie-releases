class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7606/magpie-cli-darwin-arm64"
      sha256 "20561e162d9b1153ae861d480fcb150070de5aaebb678d78a388d208e47b6e6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7606/magpie-cli-darwin-amd64"
      sha256 "33152ab62502be05df09e9b90f1cc013d54a58d742f35d25dc843de4db7eb503"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7606/magpie-cli-linux-arm64"
      sha256 "523dac0d4cb6534e3db60e2d7787ba3bb96e9f68dd953b2bb02c833d9d67a365"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7606/magpie-cli-linux-amd64"
      sha256 "f4fc30ae5bbbae9f89bbed90f0f7177d4ba5e4879cff028d058739f2c56f2444"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
