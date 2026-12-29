class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7955/magpie-cli-darwin-arm64"
      sha256 "307733e72d829b4087c1cb5092f5146977801e55dcdd40811d4d5eff5dfe4217"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7955/magpie-cli-darwin-amd64"
      sha256 "cd8a20b23379a4682131b08ffb0938d0dac680233213da770180ed5034029f4f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7955/magpie-cli-linux-arm64"
      sha256 "c4125dc82e992b5b89f961e34ef6db349261902f450ea903006d4ad27bf93e52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7955/magpie-cli-linux-amd64"
      sha256 "f71b12138e2392c1ada184b1ddf6574a8c4fc0cebe97051f803b5b8a1be36b44"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
