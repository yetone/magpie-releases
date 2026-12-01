class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5315/magpie-cli-darwin-arm64"
      sha256 "757d451c34c5c25e6a9ee08e799fba51e77ae8a4bccdd1e04d92a25344e7bdc1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5315/magpie-cli-darwin-amd64"
      sha256 "738e522741328d86216181b256443de87c7f011112d470df1db54235f4b23d04"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5315/magpie-cli-linux-arm64"
      sha256 "7abf890231c038e41886e9fcf93cf28257cb284fdcf061c40bf8602b9cd3293a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5315/magpie-cli-linux-amd64"
      sha256 "9f867faa8a203c9dac5abaa4775ada02cb194c33a57f38520e458a06a79cb6c2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
