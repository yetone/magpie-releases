class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7446/magpie-cli-darwin-arm64"
      sha256 "e7e843e45ea4c2e74d7e8cd93557ad363bbc6e2bd6e562e313761f6ff4f1e09b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7446/magpie-cli-darwin-amd64"
      sha256 "4ec4755e12df0fab92284610095e7b8310bc966a827c1f92294b624567b91ca7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7446/magpie-cli-linux-arm64"
      sha256 "0a94464f2f6a3bf214a116e51d958f51cbfa6ae5dd25e65703311281c9a3313c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7446/magpie-cli-linux-amd64"
      sha256 "5b7bae389224bfefc26e7746f6fb722096011b6ea43b99bd669d878f01c11cf8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
