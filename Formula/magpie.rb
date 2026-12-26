class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7778/magpie-cli-darwin-arm64"
      sha256 "093a35e7949249bd28396a7e282f006baaf6b5542ad96d1ac710a9bf715aa4c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7778/magpie-cli-darwin-amd64"
      sha256 "4706f7ed71c7541dfd956125585be87f7a3afb7c922e1bd977107e6bfe0771fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7778/magpie-cli-linux-arm64"
      sha256 "b3992c4695a459ed91ab1cb82eb44b436a8f7114bfce4b6aed01cdfdda585dee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7778/magpie-cli-linux-amd64"
      sha256 "04d33fd96f5f899d72398e81ed7cfe360d6143c68ea511902c1faf7429f20196"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
