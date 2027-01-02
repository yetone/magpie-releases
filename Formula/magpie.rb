class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8277/magpie-cli-darwin-arm64"
      sha256 "7d8066b19cd43917b24a05883ace48ba90ddb2d89bd9a782d73e4a0275b18023"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8277/magpie-cli-darwin-amd64"
      sha256 "903dd6be9325b0c9ae7c49f5e6fee8544f189794a58e478d9e09c0445a088dd3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8277/magpie-cli-linux-arm64"
      sha256 "7c561c3c5b2251fad589c058389993c8ee8a17d7227c5d3502980d8bf72caa42"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8277/magpie-cli-linux-amd64"
      sha256 "1e64f64b96ae89071d8b724d1cdb77574f92a2ba21b6dc066d8e70d96b825dfc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
