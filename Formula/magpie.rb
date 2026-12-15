class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6555/magpie-cli-darwin-arm64"
      sha256 "fa14bda1c8f818f5cda8de550ebfc6c17280391e9fbc4b23967a5fd2931c98d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6555/magpie-cli-darwin-amd64"
      sha256 "ab82ad1200c41383ff0974fe1f1242dce2591362f692017f6733d700073117d6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6555/magpie-cli-linux-arm64"
      sha256 "1515c9526ce237029e52f2cda702470ec4bfad40e0f1d7e78b06bae383b8b643"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6555/magpie-cli-linux-amd64"
      sha256 "74bbbea5a9b05cc29b713dbdc7d9d662f776c22a4dddbc7218fb7fa083542a7e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
