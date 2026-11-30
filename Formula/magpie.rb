class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5219/magpie-cli-darwin-arm64"
      sha256 "e62552999a8abadf0b67050f91635b9bfc340bf12a79adc64dd78164bdddb8b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5219/magpie-cli-darwin-amd64"
      sha256 "169ee2f100c60207acc850377cbfa703b1a0d0884002cf707f22e9c58e73d6ba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5219/magpie-cli-linux-arm64"
      sha256 "e230f4d127be57ea868844c7a910472855dbef56f0617604a7b51aca7a1a2949"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5219/magpie-cli-linux-amd64"
      sha256 "b616e9feb238c59c767e0216f4106b6de9050d9c1727c4d3a8a5e510721d8398"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
