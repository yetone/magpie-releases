class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7576/magpie-cli-darwin-arm64"
      sha256 "6ea25b95e3e8f105ea9e9dc8f5ba8cfd315b87d91ce78bcccc4173de06a902a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7576/magpie-cli-darwin-amd64"
      sha256 "e1370a2100b6c45e6eda8ef83cb59c58e8cab18c0cff2dddbf2a150f6f1d4a5d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7576/magpie-cli-linux-arm64"
      sha256 "f996a327494bf40eb0ecb855944acf7c3cffa8f458322e3150af613181319582"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7576/magpie-cli-linux-amd64"
      sha256 "99376292b25d880fe1ce8435b3d76aad6eb7f077618ceabff8a4f3ed02969738"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
