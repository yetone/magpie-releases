class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7782/magpie-cli-darwin-arm64"
      sha256 "4e59d5d8cb0709e9646152cf7f5b633bd6359cf533143b8e6d8980898f5e7c0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7782/magpie-cli-darwin-amd64"
      sha256 "7f1b6e45238ec5b6b290ed7d9b8409019e21754bc44e8be7de6bd050309da27a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7782/magpie-cli-linux-arm64"
      sha256 "ef2438c8e09a9dbb3701fabefccc8f70388c4d4584063bf330f6b81b04981a7f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7782/magpie-cli-linux-amd64"
      sha256 "37d0a5a07159d1372103af1b7f246eedd3e7537b7603f0c589781377791c0540"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
