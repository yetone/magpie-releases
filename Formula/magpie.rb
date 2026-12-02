class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5346/magpie-cli-darwin-arm64"
      sha256 "9d1338718a8694ee70092bd1373cf1538a0724ec7d5d91fe54e71d5fc2c6dc9f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5346/magpie-cli-darwin-amd64"
      sha256 "2a80ade07ff4c78d02d1c1e769de075a49b5c976dac97c1f622cee7b3b7770c3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5346/magpie-cli-linux-arm64"
      sha256 "670a1d6b1a29adbe2b035dcd8ffcad18d95fbddf1e478196b7c770ec50a08069"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5346/magpie-cli-linux-amd64"
      sha256 "44a6f8d574f43ff16990979634871d884d725692e94393d3f40c3b3ad0e75980"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
