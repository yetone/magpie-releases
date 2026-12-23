class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7219/magpie-cli-darwin-arm64"
      sha256 "29114b833f0210a2cf213bd102a3d9cd8a952a6e151bde3d80216854f5f39074"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7219/magpie-cli-darwin-amd64"
      sha256 "5934ba61676efdc8d9876ae12de90754bb283980e9595c3495b749154dbd0409"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7219/magpie-cli-linux-arm64"
      sha256 "a08c9de9ad52d8808ae472d1a9fb09d539d652f3f6d76a07c609a1d7c622bc20"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7219/magpie-cli-linux-amd64"
      sha256 "d3cf22643399a7cd39e0828403e0bbb03c623e57e932cb2b88ac34ffa8b213c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
