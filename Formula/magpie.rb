class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5837/magpie-cli-darwin-arm64"
      sha256 "b36ad0a6855bc0241b9d9cc8efb2f681e8880564fc3bdcadac310121d6340c0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5837/magpie-cli-darwin-amd64"
      sha256 "520143d497f483c54cc1e66ebe3e928abae483dd6b1e9fcdfce2918f528319a1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5837/magpie-cli-linux-arm64"
      sha256 "67660621b876f4dc6ca0a1cbf51bc97d82d0a6e290718f02cb720b48364e4c8e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5837/magpie-cli-linux-amd64"
      sha256 "ac9f592443afa291fc06594ff954ae3d5a71820172771726276397d0f5657812"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
