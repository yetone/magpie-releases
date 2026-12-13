class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6415/magpie-cli-darwin-arm64"
      sha256 "4ff9785c376c0a7393b53f61d7a3b55fee80920c670dbe46bec13a8c843fde08"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6415/magpie-cli-darwin-amd64"
      sha256 "d4891cc05df65eb00b709f9ef3b418705610bdb419092e3e3f3f6572b386621a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6415/magpie-cli-linux-arm64"
      sha256 "51b928c58c1724957342e868dc31acb1d38a5b93f4804802404cad585a5efa14"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6415/magpie-cli-linux-amd64"
      sha256 "84106b31aa12678d82f7bb86062344b244cd4c5ead0d19e5e7bba02d7105e4ac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
