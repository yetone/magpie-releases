class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5327/magpie-cli-darwin-arm64"
      sha256 "9b2c438aca516de212aa4e4ba8d655f0d2a3b89d1a9cfbbbcaf9b5ed0667ebb2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5327/magpie-cli-darwin-amd64"
      sha256 "4080c810a0b8f9a131060e41dabf6820ab009adf68334eb9f028c91375c4f2cb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5327/magpie-cli-linux-arm64"
      sha256 "26268796a2ca4d2a912187679532f6f24091f4eff54182d17c56e14ae2497f55"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5327/magpie-cli-linux-amd64"
      sha256 "1201a6e04323686b163a1e602d3a2549bb47e8d0c2e8fba25ac0479ac9e608f8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
