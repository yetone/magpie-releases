class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6940/magpie-cli-darwin-arm64"
      sha256 "6fd0417376a937eefc4fd1eb71986a90d57ded4bc7d094cac0e6e9eeb7d0d5e0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6940/magpie-cli-darwin-amd64"
      sha256 "05e3fe09f36193942928c5b1d6761b31fd8ae1e57a23a9e2dae4b6238f9bfabe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6940/magpie-cli-linux-arm64"
      sha256 "f9edab98ffa3deca805443fb741017c98fc1384b67c70187c1996d7df2a9afa5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6940/magpie-cli-linux-amd64"
      sha256 "617eadb994f1c31d2c20624ab9b8ff1be6d5a1a2f380e692ca1d3e7b80b1522e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
