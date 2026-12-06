class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5847/magpie-cli-darwin-arm64"
      sha256 "0cfd5d8fb52ed06836f31830f715958c646041ed7abb5655958362c907fe4d51"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5847/magpie-cli-darwin-amd64"
      sha256 "f396b3d6ca124ceaba39f1cee43050e03d8473ae81b35abcd7a902d1d0acb30d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5847/magpie-cli-linux-arm64"
      sha256 "97647752c3a7266a72e4d78a4243057c9947255f5e993304dfab43386cbd7531"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5847/magpie-cli-linux-amd64"
      sha256 "705b5cc3b471b3bc5476b2d7b2181c2b5c2407a21bb47abcd16afa1c6f508aa8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
