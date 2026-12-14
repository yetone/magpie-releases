class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6480/magpie-cli-darwin-arm64"
      sha256 "1a60825580414ba227113a0f9b2dd0fa686ea9a05a5e000444190c84b159f36a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6480/magpie-cli-darwin-amd64"
      sha256 "ffb78f13a98ce886803567e986219a55230bda0ed82de4a0df7cfd63197a0500"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6480/magpie-cli-linux-arm64"
      sha256 "0b5ba434eff14081f5cd08151f464556c0d99b3e0a36eba9bc69dc7277c06494"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6480/magpie-cli-linux-amd64"
      sha256 "a994462438ab85cc8cbb82b01b74f57fb8d0da2d5cb6b1d01b21c2de4d17496f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
