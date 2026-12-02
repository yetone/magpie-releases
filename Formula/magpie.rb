class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5367/magpie-cli-darwin-arm64"
      sha256 "d89c13b757f93a06404ab32b34b5cc9735c51a3b9b66902cd5a1c0b9e3836d93"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5367/magpie-cli-darwin-amd64"
      sha256 "f638ad78ec36ffe29fd1678f2b081b7412eb5307b421298a0b3ba51a6a4babf3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5367/magpie-cli-linux-arm64"
      sha256 "5b652ab71eee88d31efa52ae72d0680b185205e250be827f2086185d660b6e37"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5367/magpie-cli-linux-amd64"
      sha256 "d2fc0dbad162826ccd81f1eebda1298364898446b9ffd5025b1a6f4fd0591acb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
