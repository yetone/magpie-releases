class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5395/magpie-cli-darwin-arm64"
      sha256 "606b6f17597bf886ff291f3117fff3cb3959b06af045830c6141dac24a101e73"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5395/magpie-cli-darwin-amd64"
      sha256 "557f6d2b7ac8c21dd375060b430bba6aa181a1a0794549ca2bf4f9b3e19aaa4f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5395/magpie-cli-linux-arm64"
      sha256 "3684a42c266edaac060941eb912ea2390e52b44745fda202a35029a5fa7f89b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5395/magpie-cli-linux-amd64"
      sha256 "4de8fb8593cb49d427a5713cadc938c13e663381c91bdd9c61c91c748daeb680"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
