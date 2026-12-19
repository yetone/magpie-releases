class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6731/magpie-cli-darwin-arm64"
      sha256 "d85cad47dcc6f7fe9a63bf287a596069930f2e113c317bb3ee367d1b5ae591b2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6731/magpie-cli-darwin-amd64"
      sha256 "2d9d33fdebfaac7c0de9e03393ad99f6a04ff85b103ccee2b52bc3f2367a58b0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6731/magpie-cli-linux-arm64"
      sha256 "6f066c1148e01816b38bbf0f510dab8a6fb68422ea55c7ad4a9c6cfaa563cdcd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6731/magpie-cli-linux-amd64"
      sha256 "e92a6d1c4032e31be0fcbc4435bed545b051d7fab2a148c0895969b0b3f351be"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
