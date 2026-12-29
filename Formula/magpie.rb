class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7939/magpie-cli-darwin-arm64"
      sha256 "9be20aef250dc4794377203128718903770debe9fdaad70481f808eb89c7682b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7939/magpie-cli-darwin-amd64"
      sha256 "48f41e6550ba950336900d48811a422ad43e0da19a19980325dfe47181a36582"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7939/magpie-cli-linux-arm64"
      sha256 "af98d83545dbbbfe23ed4bbd7e3d4bec78586f6b6b092f7a335e1f74830695b6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7939/magpie-cli-linux-amd64"
      sha256 "5e23bf783b4707e2bbdcbfe486ca05a63e16585ccbc010ff5c3d7a8b44c0b973"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
