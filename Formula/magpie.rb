class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6824/magpie-cli-darwin-arm64"
      sha256 "4564ce2d5ccca2f442ffdfd68a4e9ae4a39702282046e801059b3a355dcb326e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6824/magpie-cli-darwin-amd64"
      sha256 "3edb62f579d7f359e728f8b68ad571e967732444106fb1a537c7bcd57c522867"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6824/magpie-cli-linux-arm64"
      sha256 "23bb946e10d9583a099763d664af95a940bf32f2f170a1619a4e24e72e71bd2c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6824/magpie-cli-linux-amd64"
      sha256 "912ef3c9256d290fe4be435c06c6457befb276e09b42a0b23cdd9678703a3c1a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
