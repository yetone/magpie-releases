class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5591/magpie-cli-darwin-arm64"
      sha256 "bb63a854fa4af28cb17e03105e2ddd918a0c444fe9c2fd86b1d805bb7d71b763"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5591/magpie-cli-darwin-amd64"
      sha256 "fb20d39740dc04041bed1a5796ab845b24bfe58f703fdc2eb43c0d2f966cc39a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5591/magpie-cli-linux-arm64"
      sha256 "cbb4c9591194abeb2807838389c803db9d01d51680e9ea12b6b156a47e719dbe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5591/magpie-cli-linux-amd64"
      sha256 "273a5190fa09a257a9fab2bb7dc7a103a7f0cd0056e6e7a75ea870d365d13c38"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
