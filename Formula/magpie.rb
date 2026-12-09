class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6025/magpie-cli-darwin-arm64"
      sha256 "55a847b206e8e9fbf96005422c1150fe80c15bd50029c52dc9986c4bfd0fb805"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6025/magpie-cli-darwin-amd64"
      sha256 "a1816c83901bb106ae2f687b4178a93c721a3684355204c1e8a04bf3205cf71a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6025/magpie-cli-linux-arm64"
      sha256 "d32fcd0f6350acf81e4413a238bb6e8a6fed5c26203f70cd9bcd92bdc701258d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6025/magpie-cli-linux-amd64"
      sha256 "00cae9dcd0ab794e790b863a06f92369176e6a58e58d891072bc07aab23f99ab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
