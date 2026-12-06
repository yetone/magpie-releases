class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5851/magpie-cli-darwin-arm64"
      sha256 "cb7ec9e242421cabd24c4aef97dda27187fb38b59e7b974d9da5939ee3c44116"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5851/magpie-cli-darwin-amd64"
      sha256 "079d7fbdc73aba2462af68cbf38ca6bf3aac15860cf7ac4fa9c4d57b2c96ddf9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5851/magpie-cli-linux-arm64"
      sha256 "5460edd687a6a16c68aeaaeb456ff82629d216b214b135d1e3bc47dff3245c0e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5851/magpie-cli-linux-amd64"
      sha256 "446cc6f4f4fdc606d9f7e2d9acf1ba43264093459097460d75c96d8c324dc4ec"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
