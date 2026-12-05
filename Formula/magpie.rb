class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5751/magpie-cli-darwin-arm64"
      sha256 "cb70eca2dcd05675144140eb4a742f4586b7de706a24845172ad5d78ae051a94"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5751/magpie-cli-darwin-amd64"
      sha256 "d19d0e466b4fa312ab5c6506a2743b592be297df80bf0989baba4da5c05fbab5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5751/magpie-cli-linux-arm64"
      sha256 "480789713ed6046aebc589c036c29c62cfd1cb0c044e3ffee5a648b899e9e78d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5751/magpie-cli-linux-amd64"
      sha256 "e6f280562b5e9a6e6db8dd36f4fed121e9d8c54fb62bc27a7993de08f1bb45fb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
