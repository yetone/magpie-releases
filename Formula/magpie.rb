class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6303/magpie-cli-darwin-arm64"
      sha256 "9cb4b30418faf131950058a5df01425182dba40514ff8167780487c8f418011d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6303/magpie-cli-darwin-amd64"
      sha256 "70dfb1d0e651eb6f117cb794cb70d0f752b9a23a0d4c010cc0bd2480b159f97d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6303/magpie-cli-linux-arm64"
      sha256 "e89be40ae297de491a4a99cb1dfd9e7b16fa54f26ddf33f4711f0eafa33af978"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6303/magpie-cli-linux-amd64"
      sha256 "28599058ac76f8a9fa8a8038b63727ec0e107ebe159b35bec879f0da0cc2a052"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
