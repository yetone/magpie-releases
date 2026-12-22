class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7123/magpie-cli-darwin-arm64"
      sha256 "00edce2276ad3c334e9dbefda6bc772caec9b2b95ae149910b7e50d4e1a702e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7123/magpie-cli-darwin-amd64"
      sha256 "7dd8d62ae6fb94cd3c398550e1493f43c22d6a7056d52d9c4ef2409582b1b7bb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7123/magpie-cli-linux-arm64"
      sha256 "eb96d9c1fdb7ce3cbd90ba01d2f0b1c640bf83e3f2231a716b2a4638cf6e0cc8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7123/magpie-cli-linux-amd64"
      sha256 "d1b1646044d2ffc3bd722be9ed7ba5882c6f6475b25e5428cad6b059c714fd5b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
