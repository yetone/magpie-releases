class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5682/magpie-cli-darwin-arm64"
      sha256 "2dabc12db5b1eda6a9cf156a66bc3786ba3ce6c6555f91cce7122c93a3942cbe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5682/magpie-cli-darwin-amd64"
      sha256 "681eb99c28d767503e3d8baf3e4240ed9c1f2095d6f8c62ea98a96b7e87821ad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5682/magpie-cli-linux-arm64"
      sha256 "0e1f31b43588265fdae29511c3b62312de3ffd5a37c029131ad781c50ab89ff7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5682/magpie-cli-linux-amd64"
      sha256 "fbcdb7fce31599743941015cad6418822c9ba1a654623fce6fa6a672bad08bae"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
