class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8267/magpie-cli-darwin-arm64"
      sha256 "7c7ba87a663a0cfa89f20f6be2dff34b4658d043a3689708d2d983b94fdeece7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8267/magpie-cli-darwin-amd64"
      sha256 "95cbdd3cf722d415010a8c7c401f3691b32206d8f4b7724a54558e0ab412823f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8267/magpie-cli-linux-arm64"
      sha256 "032a546c677cca8d7c02cd61258a6863a18ea8a72a25984b67a41e2434f224b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8267/magpie-cli-linux-amd64"
      sha256 "60b250efc17f68454777c27447af8bf59750f678d1af2a5ba8165b8bc5d3e889"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
