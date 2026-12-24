class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7506/magpie-cli-darwin-arm64"
      sha256 "53fd06896e90fb0f18ba61ba00f13e6691788165c4b0e1a3c8c3b4e9bb150bd3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7506/magpie-cli-darwin-amd64"
      sha256 "8750acc3ade86f3fa56e2f9a291516151baa8d5aad6834b839234dcae25ba91f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7506/magpie-cli-linux-arm64"
      sha256 "96b9c2b3a47c0560501946ae2091826e1c67a9bfd213e4d50123e9ab3b5146e2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7506/magpie-cli-linux-amd64"
      sha256 "e677664dd5ea5c7ce214f28f0cb65fbefbd714eed88e62b233b98663199f10c2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
