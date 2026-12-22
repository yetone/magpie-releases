class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7122/magpie-cli-darwin-arm64"
      sha256 "9e3845154650e3fac45f52e3c43d6874bcb3183ee4749ad2962cd33bcb57ea20"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7122/magpie-cli-darwin-amd64"
      sha256 "fecdd10cb80e9f997b78a6141f3d28fcd21ab8a56fa4550ff7ff4b5da12b0ef4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7122/magpie-cli-linux-arm64"
      sha256 "2a1bef4bc415b28c56e00a18e732a665d0697c644a971ea2f26256cd9bc00155"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7122/magpie-cli-linux-amd64"
      sha256 "6b94deb2649f523094fb9e8ef149ee7ca758c24c09c254c0b90702690bf70e15"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
