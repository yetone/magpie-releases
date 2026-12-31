class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8103/magpie-cli-darwin-arm64"
      sha256 "842550afc667b8f37ffc2acfe818e3cb591ba529edbb0772f174c27efd458344"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8103/magpie-cli-darwin-amd64"
      sha256 "82e536dc4e1ced1d85f83ae3eabab68750e31510eed254cc22196c3dc963ff2b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8103/magpie-cli-linux-arm64"
      sha256 "65509bcc6a653fff88dd17dae4f816326de3ab6a51da13ec25feac5c26a235b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8103/magpie-cli-linux-amd64"
      sha256 "6e71ae9510f4b08cd2591c84736d92ce228c6c378f0dc3ad7efecd25cdffe034"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
