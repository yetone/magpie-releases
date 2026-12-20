class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6865/magpie-cli-darwin-arm64"
      sha256 "0add34540d8133c5fdf59ae6843cdc6147bff322f80077185289569bd77dce00"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6865/magpie-cli-darwin-amd64"
      sha256 "1c748f84175699a2146bc714140abf695bdbf25aa7b3e78b873a0ef52fcf2402"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6865/magpie-cli-linux-arm64"
      sha256 "5e3d4982fba8c4e9fe83a7f77cb2a18124bdc59201210b6d37711d53d8e92fb4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6865/magpie-cli-linux-amd64"
      sha256 "84a6298a6cc0f62b337209d841a5a111f54be3ce98b7a88ed348505341a3bc2f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
