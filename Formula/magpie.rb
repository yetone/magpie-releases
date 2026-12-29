class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8009/magpie-cli-darwin-arm64"
      sha256 "afd8680fd9ca10f968a45f781070246a8a6aa4fd1e0cebd672cc961f48be64c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8009/magpie-cli-darwin-amd64"
      sha256 "b49354a5db0cdee08b915ae0c047cce8e359c86a25e1415d3b5d8b4bef6776f1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8009/magpie-cli-linux-arm64"
      sha256 "3c8d5ccca940364e273403cf346ae5cd65acf35f69d4217a07aab161f548d89a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8009/magpie-cli-linux-amd64"
      sha256 "45aed27591cdd806da882c86879183ae9d6808f82c08b03d7f9ce3d46a99df8b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
