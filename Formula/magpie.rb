class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6099/magpie-cli-darwin-arm64"
      sha256 "7d88b138567a61c149f7def48115b80498b5d716b8799bb4d34a97f871c7158f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6099/magpie-cli-darwin-amd64"
      sha256 "48c13da4e41c4d59559430f8a5b7e606e64634ea528f269035ccec4bf6a37dd2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6099/magpie-cli-linux-arm64"
      sha256 "099c7b707a71c23fe2400d38f483a1951f6556b4d00bef3dad724be40508e623"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6099/magpie-cli-linux-amd64"
      sha256 "791e7f37c57422eb0c5bb2de8ba462df23196e5a1149c4c3941d9fb3f1701408"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
