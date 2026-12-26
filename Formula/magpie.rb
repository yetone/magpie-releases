class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7780/magpie-cli-darwin-arm64"
      sha256 "e2fe73a598c43553cdbf0b4417d9fcea0eae8734b64bb3143025f6342de5826a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7780/magpie-cli-darwin-amd64"
      sha256 "bbfd97f59c5057331f2a0611de33cf7fbb9ada41d384d887f30aeb04143c80d2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7780/magpie-cli-linux-arm64"
      sha256 "2f4511f9ce95c4cc47dbb84de7c320155554187730a9d57212bc31d2798a0e59"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7780/magpie-cli-linux-amd64"
      sha256 "51fab59d61299f44d2a16f0df7fcdbf36916d47bca01c91e35a01b2535bde454"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
