class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6351/magpie-cli-darwin-arm64"
      sha256 "e9a0bf6550860df78d304cb60fa335eb586a493cda4298d89b89d673a7a8739e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6351/magpie-cli-darwin-amd64"
      sha256 "5ef71e52f106ff54bbb831eaaf499c7c5935e6f9f1e7fac7d1f185d67ba85cd3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6351/magpie-cli-linux-arm64"
      sha256 "41935adc2372f428e9d4b5ef2cd374d58b30d6782bd885f86ec48a3933e9c95a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6351/magpie-cli-linux-amd64"
      sha256 "1927c9586c6bd9f1f1dba0d9e84af913de703613e4604b6477158c44a155bd9b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
