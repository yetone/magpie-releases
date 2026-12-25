class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7575/magpie-cli-darwin-arm64"
      sha256 "c90912d7681abdf0fd3fbaef058106801775379e26de0df67eaa2cde55bb94f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7575/magpie-cli-darwin-amd64"
      sha256 "a1b21c746d7c195866ad7117f652578258149813dc1ec191f6abceb8dfb9f6f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7575/magpie-cli-linux-arm64"
      sha256 "e885525c973ff35b6090025c78b99752d5d67d3f2a6cbeb0aea7a219bff92009"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7575/magpie-cli-linux-amd64"
      sha256 "9ead3ba228f9e010425bc5e97533e0b9dc5246ec2258cd97d422a86593d8df29"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
