class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7921/magpie-cli-darwin-arm64"
      sha256 "658eedb8cbd045635c6a38533fe28d002103288e29d653c286066aa66edb7b08"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7921/magpie-cli-darwin-amd64"
      sha256 "c9fa0570d3672216a01f364b69a5f0d720f9073657ff2fcb228b6d7c31855a30"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7921/magpie-cli-linux-arm64"
      sha256 "8a2219b3c3c3e98396f66fab17d317d80aa3e5b4ce8025170d75697e398382bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7921/magpie-cli-linux-amd64"
      sha256 "4187879efb082e9df91fbbbdb246cf6b47b37d163c33200b2d9e1a2276ed1f3a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
