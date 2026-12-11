class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6267/magpie-cli-darwin-arm64"
      sha256 "e7a8eff57e94ea4d1e99b1f81eaeaf65024d5497894852de6c7b9b94d1dccc6f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6267/magpie-cli-darwin-amd64"
      sha256 "83fe5478a046c09c62e4ab4899bfbe78844fa46d72659cd36970dde02f6453ef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6267/magpie-cli-linux-arm64"
      sha256 "d61aeb3da3854324dfea587c8a02e94d6c0a10585b2dfc22f25c3a7d6507a3a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6267/magpie-cli-linux-amd64"
      sha256 "42d734c85591308914e914bac570105cb45896763ca477fd250e607ffc16e327"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
