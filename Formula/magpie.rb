class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5774/magpie-cli-darwin-arm64"
      sha256 "205db12c4a7c67fd8a1b7e73c9a8f2e11f92945acacc639f650e2a1db7cd8ece"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5774/magpie-cli-darwin-amd64"
      sha256 "4cf29d7cf740bd2dea6bddbad9bb8b9de45d021d8f90394c5b4e8d9d5760237e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5774/magpie-cli-linux-arm64"
      sha256 "8739314c803e70934ae84df5183c4f960a156b506d53bb0c8070bef830c927cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5774/magpie-cli-linux-amd64"
      sha256 "c3b5752d9f00590ce1efc4e81be8129d02c2b0c04defb3113b13ebe153ae4c5e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
