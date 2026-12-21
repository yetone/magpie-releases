class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7039/magpie-cli-darwin-arm64"
      sha256 "46906d3e12d7201818200748b96b96617517ab394914642e03d6f3961c1aeae4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7039/magpie-cli-darwin-amd64"
      sha256 "e383a489ce886843e64798d3215c283ee507487f871b14326e2565a60c47b72b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7039/magpie-cli-linux-arm64"
      sha256 "083898e1eeac0af70eab3a3899a30e362ee5c66d3f1739c35709fc6c295bac11"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7039/magpie-cli-linux-amd64"
      sha256 "a8131122360b8a78b9022380fe0eaa57226e32f37c023a216e107aa926514687"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
