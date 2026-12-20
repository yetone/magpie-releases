class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6968/magpie-cli-darwin-arm64"
      sha256 "e9a5cfaafadf5384fd6f00bf4c8a285e8c6bd9fa1980c376798e59dabcf0ca7f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6968/magpie-cli-darwin-amd64"
      sha256 "726abc68768bc7410aa93378e23fdfe4f92b9e267d06f28f65d7c7eec6ee9133"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6968/magpie-cli-linux-arm64"
      sha256 "52f547d6d1b785d4b1f902b052e32ff9444acaa31b20062eefaed58a62b55534"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6968/magpie-cli-linux-amd64"
      sha256 "a520a7734565615047f88d3a8ddc93814c3833aac65d86608957df72b066232b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
