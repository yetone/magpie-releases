class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6862/magpie-cli-darwin-arm64"
      sha256 "6731320ad708a9ecbf11f33c0e1993eba07125d831bd759f99e1062283532499"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6862/magpie-cli-darwin-amd64"
      sha256 "3ddcc2885b888539f61aa32c4f6a6d98b2553b0857a70535450d72d2905d7e51"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6862/magpie-cli-linux-arm64"
      sha256 "2e38421a9f36476107f0fcf6a8e127639e3b1ce0371f7e7c9412f0ed89437d31"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6862/magpie-cli-linux-amd64"
      sha256 "d0c038773cbaf522bcafaeee1ea17066e42b9f47d7a6106544ad63680432fc62"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
