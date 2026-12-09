class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6053/magpie-cli-darwin-arm64"
      sha256 "3353a642002b80808c74d389a9d0e33c4eadd6babfb15f8945a240a29c7d8bc2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6053/magpie-cli-darwin-amd64"
      sha256 "a4c8c3efc51cc76f37b45e7fa48b248da9a750be8c6b0d25e93300c7b92f7a99"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6053/magpie-cli-linux-arm64"
      sha256 "6520d32d8c3f355dbbe47dcb7c8cf0c50efbab1b6944db886fc40eb2e27a72d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6053/magpie-cli-linux-amd64"
      sha256 "9a5ee3c0193885c17bb98111d604df6794c2fc3d0c6da9313fab04f3e8d7c899"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
