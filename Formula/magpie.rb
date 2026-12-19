class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6799/magpie-cli-darwin-arm64"
      sha256 "e46a950f30831985e0ecaf666cf5cdc0f70d8de693402130720aa8a135901c58"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6799/magpie-cli-darwin-amd64"
      sha256 "7ed4c09166474f17096f9e149e1ca662708dbcefc960554811303f5ef680369d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6799/magpie-cli-linux-arm64"
      sha256 "221c9a96901f1362551627c4875619f1edc3cd1e532790c81545a9cba6e73d16"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6799/magpie-cli-linux-amd64"
      sha256 "6b15d452a6fbfe86745d4bb985e9320cb6b95d89bc1c744d2f70b642e62e0e17"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
