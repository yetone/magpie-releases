class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5673/magpie-cli-darwin-arm64"
      sha256 "a981be31ee5fb5b8c429aa4f3d2213c7b6a43fb6eeb5fc240fdaf8bee5294697"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5673/magpie-cli-darwin-amd64"
      sha256 "f80db232b7d1b0f786e7e45cabf0d12db7c5885815a8d160c061c76764ea3240"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5673/magpie-cli-linux-arm64"
      sha256 "06141fffb322df7be938d505d86e04330148c9e31ad9150f80f76c262f21be2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5673/magpie-cli-linux-amd64"
      sha256 "e5977b7d4def18d4104bdd8449164b206e6e43d560da894e89b917eca375fae0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
