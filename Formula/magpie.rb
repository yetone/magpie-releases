class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6656/magpie-cli-darwin-arm64"
      sha256 "51ee743d40f94c32d6bffe28a64ea04092355068baa3f291dedb856d2ecc2140"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6656/magpie-cli-darwin-amd64"
      sha256 "12d7aa0f6e46f83397ba710895bea71d740de07ae2daeaa8f8a5df06cd79af1a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6656/magpie-cli-linux-arm64"
      sha256 "71bf19a2214f033cb3338e0df6995c3238076159e0640093b80f86aca4cb54cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6656/magpie-cli-linux-amd64"
      sha256 "da25fad0f52ab96273803a65ed81b7d8bb48b3afac719106a8df53f4ba787d1b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
