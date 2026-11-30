class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5153/magpie-cli-darwin-arm64"
      sha256 "002900c9f27848045e06f749bc92876c2421b8ee4dfb8bc9f721edb7cfdf18ac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5153/magpie-cli-darwin-amd64"
      sha256 "c9233760d65c3a7f6c5dcf954ade32084829bcbb49358174a6580bc876f7df60"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5153/magpie-cli-linux-arm64"
      sha256 "0bb7d97cca7a3715ee35467fc0b61a00ace3d768bf5cd86024d9f5c4ee04e1f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5153/magpie-cli-linux-amd64"
      sha256 "ce56f427b2d70b8b4d2b1c12b00e0994f57f0cfaf8532983102a05a0087f6478"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
