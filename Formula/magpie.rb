class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7427/magpie-cli-darwin-arm64"
      sha256 "27cfcf384fd4cf05234242e29a27480e56fe08c56dd61dc4bad4438bf15b8413"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7427/magpie-cli-darwin-amd64"
      sha256 "11fc0216fdbd3f168b327b1d45681fdb2d201946c077fd0517de26cd405a8b8a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7427/magpie-cli-linux-arm64"
      sha256 "e48aba0af392775f676b118cef1dc036763b394fa00b17e0b32cf150ff62186c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7427/magpie-cli-linux-amd64"
      sha256 "ce790d960a6f7f2cdb664b8e8b662451b426ffac0f28fb831a9bb48b4bd9b150"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
