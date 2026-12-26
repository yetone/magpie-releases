class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7748/magpie-cli-darwin-arm64"
      sha256 "9b6bdc9fcb9074e52c18952aa00f7bd78639adc49aabe327138adc5224cfbe0d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7748/magpie-cli-darwin-amd64"
      sha256 "567e5306cefcd1d27022adf4e82eb62425ef52a5a7d8ea3fd76a98d2b2f6e48f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7748/magpie-cli-linux-arm64"
      sha256 "6c6fa35a2adcd5602eae9539bd9840392c589eb0e4ffee4d18c8d8a59c85703b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7748/magpie-cli-linux-amd64"
      sha256 "480c1398ebc9af69d95f905eceed0e396f553ac3c172b8ac4ebdb232b0e76b79"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
