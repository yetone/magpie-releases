class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7589/magpie-cli-darwin-arm64"
      sha256 "51d64c6820a55f987610061764d6ad0ecab1bb489350f362be6baf33f6bcf5e2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7589/magpie-cli-darwin-amd64"
      sha256 "74263f574d6eae425b4d0d4f59643137cc16acbae45d86a33f20c691e95395eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7589/magpie-cli-linux-arm64"
      sha256 "3d00169f12d3da2b481eb4320169a112dae682e30a6fbc25808132e55ee3a25f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7589/magpie-cli-linux-amd64"
      sha256 "e6e612dad41dc4d74fce42bbf68893aa6981ddbdf01981f4ebb55b7524db07c1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
