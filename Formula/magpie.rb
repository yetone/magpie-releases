class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5934/magpie-cli-darwin-arm64"
      sha256 "1376fc8173001f1870cb15ac3edf6a231a116b73ec3701d2665a8e9dbc8efd07"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5934/magpie-cli-darwin-amd64"
      sha256 "7df2baa61a18ab2057575b43f46d3b79940f4ea30eb92d96e3169672b2fe2b86"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5934/magpie-cli-linux-arm64"
      sha256 "ecdcede27d46891a11d0460bcdb0ce93c7326c3d81e6f874c493c3a3ed08bdd8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5934/magpie-cli-linux-amd64"
      sha256 "a019b7aceec1977dbb54758fa31b6359e385b3eab0c85b1f62fa6f766d88d844"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
