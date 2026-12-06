class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5794/magpie-cli-darwin-arm64"
      sha256 "e604b0830d9eb298e95a8aab8c53309384802c930332e0458986a090e4b88e84"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5794/magpie-cli-darwin-amd64"
      sha256 "4daac1e012868d7c0bfd3a6c1bb0201edf03553f637c548ed12f8d88cb7455c1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5794/magpie-cli-linux-arm64"
      sha256 "d82067926141726c475f2ce13c55aa51324800617e6678f4b3d7ca96a70ff08a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5794/magpie-cli-linux-amd64"
      sha256 "f60cb10be74478dad2b259436ab4e1bdb8c181242a7632e28f5dee112e26f14f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
