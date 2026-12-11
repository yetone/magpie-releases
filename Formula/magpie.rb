class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6234/magpie-cli-darwin-arm64"
      sha256 "8d99cdbbb3b48a5ba61137553692cc074c8041922b68ea28ae5c927e96b9d136"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6234/magpie-cli-darwin-amd64"
      sha256 "200915188c6837c36cecf28d44cbf03afa844d5a960cdb88020480f61421f8c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6234/magpie-cli-linux-arm64"
      sha256 "f21f53c73c2b0abea3a13e391f3dbcff85f4f263cfeb1dd125837a8aaf07e5e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6234/magpie-cli-linux-amd64"
      sha256 "d2b08c2e5ea256890def70a2de6bf91b530af539896106d7fb0ae4a9c1fb069d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
