class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7712/magpie-cli-darwin-arm64"
      sha256 "234029643be7db822d41acaddd0cd1233f2160eda3786b28d04478f7b7bd8629"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7712/magpie-cli-darwin-amd64"
      sha256 "6fe160aac10988e4e43fe31f5b9e80eca1478c2530f7626e07f179dc7bb5ace2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7712/magpie-cli-linux-arm64"
      sha256 "aff4ee95d5082c48404acfd8a9f106fbe7ae1268d78dddbc1a128668624f074f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7712/magpie-cli-linux-amd64"
      sha256 "171453b117c400753a75637c2a6e9cea4f0a29ee63be657877fb230bb8582e42"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
