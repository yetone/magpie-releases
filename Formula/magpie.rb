class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6395/magpie-cli-darwin-arm64"
      sha256 "3882a0beb11183f6824e96fe9b13900913cbed7d7b8ffa96e180c36297ec45b8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6395/magpie-cli-darwin-amd64"
      sha256 "a89b75a38426501324a5eeba4e11499186a32b868b39a9c76536561c121db4ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6395/magpie-cli-linux-arm64"
      sha256 "9d0bd2b40b0afaad0e9e82368292ed161769d3dc8b641a2cf6425f269a087653"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6395/magpie-cli-linux-amd64"
      sha256 "e397ab8f66389bdc6aa2ed4b8e0aa18c9e00d52ea12c9e1aac73abf102d54fee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
