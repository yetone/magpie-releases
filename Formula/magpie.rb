class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6294/magpie-cli-darwin-arm64"
      sha256 "1048a73e7ff0e8022b04a2b47c2f851a140d1b552ca42413de5184c94568fc22"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6294/magpie-cli-darwin-amd64"
      sha256 "bade83186fedb2ce4166e842a2b1804a0bc972d060d50da1983e6e0159c5ee3f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6294/magpie-cli-linux-arm64"
      sha256 "873e489279d50d02bb0891c7e2ac9e919cc5b52473781d594bc74034f9d1c1a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6294/magpie-cli-linux-amd64"
      sha256 "cce8938775dce7cc136897716239d635d78a27dfa7312ebc6e509918638e547c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
