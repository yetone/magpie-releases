class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5745/magpie-cli-darwin-arm64"
      sha256 "a0e3609fb174548ec04bc63e7c5493c31ec9d718344e15e68a3f58b57b9523ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5745/magpie-cli-darwin-amd64"
      sha256 "bd4ec3ac624dbd1934b8666e15f4b3c28e4216ce25093dd14945a6b250055a9f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5745/magpie-cli-linux-arm64"
      sha256 "bd8f526173da6dbea3e954309f1915f488c88c3078b3a0468dcc42f59667829b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5745/magpie-cli-linux-amd64"
      sha256 "3c269c64ea2d72af0813c7a9cdfd1c02e1f5cc25b6be107087c92814821fb98f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
