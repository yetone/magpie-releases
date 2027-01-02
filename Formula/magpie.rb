class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8281/magpie-cli-darwin-arm64"
      sha256 "d734d05f43b862361b4c262ff0a674bad4537fc527a9b196993bc726b06d45ad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8281/magpie-cli-darwin-amd64"
      sha256 "842bbee910afa155fb32f915731fc0c682dbb22f9d4462500dc995de074c60b7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8281/magpie-cli-linux-arm64"
      sha256 "3c35d7ebe28dfed49283c0c12aed3902a8d8f18968e3ee1eb6d80f418ca556f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8281/magpie-cli-linux-amd64"
      sha256 "ea8668a1f5da3a037e3cac668bb3df54a0524c5b7f48c023d6037f42b10101f3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
