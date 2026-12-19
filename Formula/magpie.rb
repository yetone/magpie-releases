class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6753/magpie-cli-darwin-arm64"
      sha256 "6e9696eea201de1e647d5e809b4506c47b4139d84f829cdd2f1c027b64e068d2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6753/magpie-cli-darwin-amd64"
      sha256 "c05afb72546319d9a88fb79209699acea1e4f575f497f77286c48b0bc2adaf94"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6753/magpie-cli-linux-arm64"
      sha256 "ea128d53f7ead5f1b1d4d3ad0e8695a0bb242f5159c0f242cc6283798e0eb7bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6753/magpie-cli-linux-amd64"
      sha256 "25a4d739c947e213ac7a4287dfcfdccd2bb5b0bd1ff270b55dc4ad57d39cb4ca"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
