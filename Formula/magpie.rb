class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7844/magpie-cli-darwin-arm64"
      sha256 "e07c1f43b9e39262a8ba1e8a49bb30f6369bf34c80190ba8ddbff63e70c009b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7844/magpie-cli-darwin-amd64"
      sha256 "d0800625006fc16450288e5e2e8788bd03e0c5904b8d4858091948d29c1f7289"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7844/magpie-cli-linux-arm64"
      sha256 "76cf762195854f378f82bc0f0a03458159dfcc21a9b8186a4a2d5ec411e64af5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7844/magpie-cli-linux-amd64"
      sha256 "0dc727bd5281b3fb733a898e9882dbacb630de01be577cb5bec8783208a14e79"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
