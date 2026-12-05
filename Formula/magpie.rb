class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5702/magpie-cli-darwin-arm64"
      sha256 "2e427ca2b8ec709a6f482b7c5a2c98e53c9727417e7b970cf6345c12311f0e6a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5702/magpie-cli-darwin-amd64"
      sha256 "02fb37455356a32f3bdb6e397c1e0b65a9b23fea1f1de10d4ad301b5ca7f6156"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5702/magpie-cli-linux-arm64"
      sha256 "680de6806597d47bfe880094f1d82fcec436270ecf5210c56e4725d285f716b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5702/magpie-cli-linux-amd64"
      sha256 "b31813aff384c8f3ec9bf7d1be925ab968528550b839831dbe2b8c968140be7e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
