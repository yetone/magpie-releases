class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7793/magpie-cli-darwin-arm64"
      sha256 "7a497a165043d90742ae9ab6f1508bc239a5285f89698ef113146a1ef024e840"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7793/magpie-cli-darwin-amd64"
      sha256 "b4e459a7fa3d92aa493a1734403c2fb7792a0750858124607b738a8618c8082f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7793/magpie-cli-linux-arm64"
      sha256 "c0ee1e0e557512e4cd9566cb4509a8fcfc3c3b634faeb15cb3d7420e4b7e7c47"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7793/magpie-cli-linux-amd64"
      sha256 "b53b498cda83f6c1488a19148777ff6f291d7a4da7492c22915f5d56a61c2410"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
