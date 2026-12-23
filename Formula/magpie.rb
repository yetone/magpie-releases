class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7146/magpie-cli-darwin-arm64"
      sha256 "36a45a5468b0d8c03ade3b09d897f448a32ef7f0e772b639e5100911819e8644"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7146/magpie-cli-darwin-amd64"
      sha256 "126a8661da5a564a76f55f9bd4212fc531a27aa15acc148997ef5d80d1b97ff1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7146/magpie-cli-linux-arm64"
      sha256 "f6d96b2a282ac08882f910b74c48912928a52d8b5a1980c4a9101a61c9495f48"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7146/magpie-cli-linux-amd64"
      sha256 "4ba8ab4aaf2cb139100dfd2852d37494062ba9f7d913c7a0ac2092fdef7e939b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
