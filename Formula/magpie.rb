class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7060/magpie-cli-darwin-arm64"
      sha256 "96021a8b029fd8e466b98c0f592dde09644ebe69e0da071e7e2a0191a1a436ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7060/magpie-cli-darwin-amd64"
      sha256 "55d18849d9e15d736e280777bea939379c41c7cd12ee8e7589ddbedf425a009a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7060/magpie-cli-linux-arm64"
      sha256 "465dc80e7cc99819be7efad682461e5de32d5fbc319aaef8419fb06e669b0bb9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7060/magpie-cli-linux-amd64"
      sha256 "9e150bd118fc89bc9f00e3b9d4c9eed65ff9198268882807ea7920226dde28ec"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
