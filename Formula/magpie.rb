class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7693/magpie-cli-darwin-arm64"
      sha256 "a02b0f1c9f2602323c60456d3fba556980776b18127b4651c32e1efe9a4d79bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7693/magpie-cli-darwin-amd64"
      sha256 "ad45a5e6721bfde518199feacfbcb15f4d859e4a1017206612d190e41536062f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7693/magpie-cli-linux-arm64"
      sha256 "9081c74d35cb787a3fc93a9f4380e0f21dc5978bba386d730976861e043ebf54"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7693/magpie-cli-linux-amd64"
      sha256 "d59e2ee3b8b212239e7b1e0de476a409197a7d6f76867b3c1c17a673783a0e74"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
