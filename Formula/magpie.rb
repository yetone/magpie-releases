class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5110/magpie-cli-darwin-arm64"
      sha256 "d23ad1f5ed43fbfddb0ac4cac06c2b36d8ceeca5fa5d026e46111e7e1416a17f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5110/magpie-cli-darwin-amd64"
      sha256 "0ef7860c1206f14f55532580e1aa9150c7326fdf525e3aa33ed68a6accf346e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5110/magpie-cli-linux-arm64"
      sha256 "bb17d9a08f2af57840b0929aeb150d7a513966d4c22aa746b38e6abdb72112c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5110/magpie-cli-linux-amd64"
      sha256 "3b66c6039cd95e8f4f0609caf6b1c30d057c7b4a3eca2e304cbe73e6f609774b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
