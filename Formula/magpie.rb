class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5116/magpie-cli-darwin-arm64"
      sha256 "be10b5b8b0f3fc80a8416e250533a12d8da5af17e27b51d2e0f9b62bb7d32014"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5116/magpie-cli-darwin-amd64"
      sha256 "9f7abc4bc5c76427b4ab20ba94c06b3d0b6bd8df01e6068f0f379ed8f4de71b9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5116/magpie-cli-linux-arm64"
      sha256 "5997dce80875effe9b8f2d6480ca82af7b889de59a4993334248178650f0b42d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5116/magpie-cli-linux-amd64"
      sha256 "e3fd90cdfd63b1a26cb8643a91e9bafd89f2b01c03f3bfede2862a4d73632450"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
