class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8188/magpie-cli-darwin-arm64"
      sha256 "76338614f320263b459729cb5b492bbb90788b9f6c8fd44b297911cc52d7f5f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8188/magpie-cli-darwin-amd64"
      sha256 "c6f864ca540b21efbb766a3050010915032b31bf390582e00ed8af193882c76f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8188/magpie-cli-linux-arm64"
      sha256 "8c070b327d21d8bd62877c06877eaae4e9df540c3502796dfe5f2af6a08de8a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8188/magpie-cli-linux-amd64"
      sha256 "766112c41dd969b3db495e1a2c6caac0fcee2886e6495a72e084f7c83e7b5b89"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
