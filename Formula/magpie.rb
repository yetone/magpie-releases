class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5217/magpie-cli-darwin-arm64"
      sha256 "5f26fe6d9f841c6794e501316929c1fc1ac750548c3e49bfeea1e3634434c315"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5217/magpie-cli-darwin-amd64"
      sha256 "8ebd3f9f844dff233fa7bca41b1945e3715c10c1eb83cc5955e9497000b56303"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5217/magpie-cli-linux-arm64"
      sha256 "2e28eb618c727644a5e73ca169a9f7a1b4bf211cd6a0c0314a352ac6c8017f3a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5217/magpie-cli-linux-amd64"
      sha256 "cf677fb7b6700b765b3490a82ac37dcd7c4f3891e00bbf8e3f0b838ae9e8a5ad"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
