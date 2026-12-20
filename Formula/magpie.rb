class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6872/magpie-cli-darwin-arm64"
      sha256 "d0e8572138c4cee2f83f867918b90bdd5d1a5415d8aac60a4376a23106e8aa65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6872/magpie-cli-darwin-amd64"
      sha256 "dc088261a4c22096ca147a35e284374ac1dfdd0f3d67780e5b344f7ca4f5cb29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6872/magpie-cli-linux-arm64"
      sha256 "b298c71002d858be397d38ecef4f3f586d0c30fe94a0a65e72ba789dc80ebb90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6872/magpie-cli-linux-amd64"
      sha256 "a6f43e463f65bb85cd027733a68358bed30b83599d8efb578183d6386b496f90"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
