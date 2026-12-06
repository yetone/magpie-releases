class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5838/magpie-cli-darwin-arm64"
      sha256 "3ee83fcae107bd852463dbfc70ab8a6ba7edc508d5426e315883fe86787aa2fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5838/magpie-cli-darwin-amd64"
      sha256 "b173165c3ef8d090462fa6da602de598f69ddf816a564a2d513ee0baadca5325"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5838/magpie-cli-linux-arm64"
      sha256 "8470dfcb4a8639e7a18bb2a70106f21bcf00476cf9a5193b3feef837efd3d3ad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5838/magpie-cli-linux-amd64"
      sha256 "e7401f7a126f9706abdbe19159d14ce47235279b090902fbf9f98a2ec874dc5c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
