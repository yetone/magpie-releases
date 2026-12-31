class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8123/magpie-cli-darwin-arm64"
      sha256 "6d786adccf14525ab556637aa73d821a847e2f7037d9c618a75f40a70fc48f59"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8123/magpie-cli-darwin-amd64"
      sha256 "a46e2fc9de6e4d7b98e6f0eab7501b4ef1589e4f523d46ec1468702561bde4a6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8123/magpie-cli-linux-arm64"
      sha256 "523193efa2fc4a1afbc8d5e491b2ada8166c13cc60c5f6e9b447aba9e0753ff2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8123/magpie-cli-linux-amd64"
      sha256 "0c67053c18604dafe312523787f2eb9c87c8725b31d7ae962ee25e8f01ef1fe1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
