class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6141/magpie-cli-darwin-arm64"
      sha256 "6bf6daf7bfb375b9ea250621a16a0a8b7e1cc4a923acba12b395fbd0592a7d3a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6141/magpie-cli-darwin-amd64"
      sha256 "2e13ede1aa98b1efd1a55c77a94901148b963b512f71eab00b889e0ea50048c7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6141/magpie-cli-linux-arm64"
      sha256 "3315ac8fd1a33dbef593a9ae8b9272298e75ae750dc6548c4c536e9046bf91cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6141/magpie-cli-linux-amd64"
      sha256 "9f133080a104b7aa4aeeff4e351c32b5b170ec7ca087047cb2e22e3397eac694"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
