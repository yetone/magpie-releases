class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7113/magpie-cli-darwin-arm64"
      sha256 "5bb6e1ebb859c0bc982e388c0389930538458329a42e788ff7f812e5447d4b38"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7113/magpie-cli-darwin-amd64"
      sha256 "3cfa389d9e6d9e300c316747e6c6be888dca7494ca2ae218d5cd8dedcf52ea8b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7113/magpie-cli-linux-arm64"
      sha256 "3cadfbf220946335fcc4a26f999afbd9d822ea4575740c0f8b6ad55dc6bff120"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7113/magpie-cli-linux-amd64"
      sha256 "253eb5279dd6986c75a58d2fddaf568e369f3e6870e00fc088ad21b057e9c058"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
