class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6384/magpie-cli-darwin-arm64"
      sha256 "98fac63f823ba47f5dfd49b07ade355bf2f5a2d4ed0da305329f8864e9c0b04c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6384/magpie-cli-darwin-amd64"
      sha256 "03bbd5c1b922f1a5f763683d860f8ce9a22632b6e925b4731c70212f421ea9f7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6384/magpie-cli-linux-arm64"
      sha256 "126ead9d3d15015113163dc8044ee00700fff71c1ab41b6c92bf1e6a6779ac0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6384/magpie-cli-linux-amd64"
      sha256 "f0fffa2564106c6d1da0a47e686405fb41ca1a92af63faaafe80552e777bd22f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
