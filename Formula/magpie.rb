class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6271/magpie-cli-darwin-arm64"
      sha256 "89e1ba4d6624adf8d16d03cff5a1171de3667f8bc2b5a579de61a5a8854366d2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6271/magpie-cli-darwin-amd64"
      sha256 "5b636c68f8af2290008f26ea15422282eb9160fbfa9c299977aaef424dbde953"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6271/magpie-cli-linux-arm64"
      sha256 "77e7bfa25ecdb6065d97301b7f9dbb095a399397e0fb95cbca0d6e71e2f6bdbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6271/magpie-cli-linux-amd64"
      sha256 "674f0267760a5deaead6622faf629943c34b9d84401ffe0283622b4c4a6df44e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
