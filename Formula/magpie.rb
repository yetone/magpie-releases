class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6159/magpie-cli-darwin-arm64"
      sha256 "54ccb30413075c3c93ae2265bb5ebdab3f3d03dc0a7ebe7e53c9ef1c4e6f0a0a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6159/magpie-cli-darwin-amd64"
      sha256 "d0e15eff0f1572172b779d74585cba3f216b1e85c846405d82cd81f8bcb286c3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6159/magpie-cli-linux-arm64"
      sha256 "21b8dd0ea45e42666044187714c9c63e99f1bd3ab2cd659a819bbd6df7b4b5ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6159/magpie-cli-linux-amd64"
      sha256 "a54495ab18f41dd9969149f3e1494d55ce2cede0b9940090ea637f4ca3f01f2f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
