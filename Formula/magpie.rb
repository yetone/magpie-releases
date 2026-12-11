class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6166/magpie-cli-darwin-arm64"
      sha256 "b1a1aed30e1d746f242abfa325cc96c168c833524cb10feccc77d0f9533e924d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6166/magpie-cli-darwin-amd64"
      sha256 "0f94668e9aefd9d487180d39e65ebe889e99154e105a15b12ef673543f8fc86b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6166/magpie-cli-linux-arm64"
      sha256 "e52d238358ae5fecb9e222a0eed3bc85f79de497808138f7374e86de10164f1b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6166/magpie-cli-linux-amd64"
      sha256 "a1a3a57debd238664e6fc9bffb6145debf1bc9e805a13ef50abbaa0a68480d16"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
