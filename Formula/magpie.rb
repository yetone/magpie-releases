class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7402/magpie-cli-darwin-arm64"
      sha256 "c84f8ef4f95de2fc257b819138c75a745e624bedac316dc68639cafbd3230426"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7402/magpie-cli-darwin-amd64"
      sha256 "9261b852c8f96191bbee16c4fe70a8aa8e2e308ca74b988e2502342979f377c7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7402/magpie-cli-linux-arm64"
      sha256 "8395fcd822c3870e89454c89cb98c9a5f7903ff21eaa7a1d12f92970f7df9778"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7402/magpie-cli-linux-amd64"
      sha256 "85e2a0387f01a8d52fe1732d59c1dc330f2fcf7f365c399520f1088a98c93e9f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
