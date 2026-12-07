class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5891/magpie-cli-darwin-arm64"
      sha256 "f1a6ea80190cab1cce8c918b05fea52f355a33a19b79fc0cd97156287874497b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5891/magpie-cli-darwin-amd64"
      sha256 "d3468aa6842fb9e5b47292bbc7a77a5e84857a13a68364648a826fe4fda83809"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5891/magpie-cli-linux-arm64"
      sha256 "f6ae57498624b77077f7b721aa059e37409295bae20fd8b61903c7c20da8ac2b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5891/magpie-cli-linux-amd64"
      sha256 "d81d73bd59b305c4d4a8070e0c8326980e11b001d017036279b4c14d35cc32f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
