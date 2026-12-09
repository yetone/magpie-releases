class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6003/magpie-cli-darwin-arm64"
      sha256 "5c74df35d516d4738df81c75c870748e8299bda84bfe4c2ce4e592109ed214f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6003/magpie-cli-darwin-amd64"
      sha256 "6e18603aa8d1b9513daf50e0b1b25e18f85b79dfd4fd74c976953eb58f5ac6e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6003/magpie-cli-linux-arm64"
      sha256 "ab02995f31cbe4a0148839521cacfd8bcb85a8a6cdcdbeececb9f198ada7820f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6003/magpie-cli-linux-amd64"
      sha256 "eda3d559c3162e62fe8d4307e24c94cc26939ffcb46e10535d88f846ed9f5393"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
