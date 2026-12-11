class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6176/magpie-cli-darwin-arm64"
      sha256 "8910c205169302a3ae61f05ede914676326728edac6ec6f89711ce056d815fb0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6176/magpie-cli-darwin-amd64"
      sha256 "7792760a47051844340249a64c6bc01104294ce1cc879a25ac853b31aa4a5500"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6176/magpie-cli-linux-arm64"
      sha256 "d70a0b31f789d24001cb29bdd4fa73a3e60764dcd7b93f474ff0974fbb6a2d2b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6176/magpie-cli-linux-amd64"
      sha256 "3e5910c0269ff754165c9539bbed67b552fd2d0892fbcbe2bc36423158be065c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
