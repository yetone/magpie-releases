class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6085/magpie-cli-darwin-arm64"
      sha256 "5e3fbd20613025e550e995433fc3960aa135a1b11826a25ef80e85d4668a805f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6085/magpie-cli-darwin-amd64"
      sha256 "bbcef0173533ff1ae18fc52440f34d69817a356f8b1106a4bd7e47b39e734127"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6085/magpie-cli-linux-arm64"
      sha256 "879ea54f3e4c09e0ef964cd966b3c6c862d7645dbc31681e0277bde0197e7445"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6085/magpie-cli-linux-amd64"
      sha256 "72418e65c7b8ef4b6a9eb32bd45c38ec6336bff2124612499a7bf011b4b1ac7b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
