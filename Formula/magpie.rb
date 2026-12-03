class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5452/magpie-cli-darwin-arm64"
      sha256 "0ee2f920aed01b6578e2740067bf78213e79f169e981aaec8e36a29793290ba7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5452/magpie-cli-darwin-amd64"
      sha256 "149b4ab2f6e699e0961d4c8c4f106fc42e5d01544d5cca678675528fd5ca0eee"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5452/magpie-cli-linux-arm64"
      sha256 "1fa68da97bd54fdec42983be5ab20b336097da376f534ca84fdfdc55a7c283be"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5452/magpie-cli-linux-amd64"
      sha256 "05368f7a8bdfcd228146a2dc3199e2c7dfada4326d4aa2fe08b25c21a16a0553"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
