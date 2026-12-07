class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5873/magpie-cli-darwin-arm64"
      sha256 "14677409b5429783de64ef261ef2569276dc01aff47e21630f31df8955e1f562"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5873/magpie-cli-darwin-amd64"
      sha256 "a8206ba04f12d0d24fc145280676bb2f37b0ccd1e69929c92e44d7ab481782fa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5873/magpie-cli-linux-arm64"
      sha256 "3419cbd6f2a231bad5bd22b0548d452379ad94ef1734247100d8c583350949e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5873/magpie-cli-linux-amd64"
      sha256 "05a8e81a5c20767ad0a61a3a353cc26d1a7642b13e406eeb49522b7c5885a278"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
