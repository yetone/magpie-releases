class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5171/magpie-cli-darwin-arm64"
      sha256 "10db14387260f8f7845c52068ef00ebf5e69615812a41a2b28599c4da4ac9493"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5171/magpie-cli-darwin-amd64"
      sha256 "1804a24f298c449b80c5d1927b9f61cd6f5bac1b0c2092045d32e9cb394feb5b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5171/magpie-cli-linux-arm64"
      sha256 "50fec674469a38402992e82c18f513b56fd8c862db7e0080942eb96ddf480b6b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5171/magpie-cli-linux-amd64"
      sha256 "b679dd772fe14331846837c4ed5871e5226ebada5994cafc6c1298ec7cf86886"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
