class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7737/magpie-cli-darwin-arm64"
      sha256 "13557b78c1703392baee72faba73606d2ca09814d6af15dea5d40f5d42e48953"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7737/magpie-cli-darwin-amd64"
      sha256 "327020a5d25cb0f9ab8bc0386eda0f96efc1bc3fc980afb520367b94187dcb06"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7737/magpie-cli-linux-arm64"
      sha256 "84753d24d16411b4838b7660e85e2d4f60bdcbe680ed17566e2f9e20091c75f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7737/magpie-cli-linux-amd64"
      sha256 "135ae9c6ffaa266da8100720bec9c8e26a1a9cf33b7ddeb5dcad1146c5ddc15f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
