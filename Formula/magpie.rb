class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5081/magpie-cli-darwin-arm64"
      sha256 "f12555931c2498f0c640eecbc3e12a8e40e3d923fb268c7194d286c77d38bacb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5081/magpie-cli-darwin-amd64"
      sha256 "fa3fb7bacf05fa113be1af7e44fe6fd38c3f8f8e0cfcd8a56b4665d57c34570f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5081/magpie-cli-linux-arm64"
      sha256 "34b286d4c7670e75420934db9bd978d2a0cf99841722f789231fd8b337180335"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5081/magpie-cli-linux-amd64"
      sha256 "3213f3e7c7552be321c543ef636fe20f1a88742751517a0dc20227e950f0d8cb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
