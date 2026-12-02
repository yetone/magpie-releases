class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5328/magpie-cli-darwin-arm64"
      sha256 "feb8d4e7a3a80463b28c110a7df56794501c2c0ff259768d3258090b1c42ea36"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5328/magpie-cli-darwin-amd64"
      sha256 "934549286c78a1ad0faf78be55e44fcb34c89675eb94858d24567fcb29cf62f3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5328/magpie-cli-linux-arm64"
      sha256 "71649ba50242a5e6e29c1cc39e938b6e665c767b7cdff82e7c554da270795dc2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5328/magpie-cli-linux-amd64"
      sha256 "24c7abbd113f0cc4da4abfcdcf35642810d5095655525462b17b009df53fd021"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
