class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7618/magpie-cli-darwin-arm64"
      sha256 "80957e87ba9e639e2c9148f7c0e01cdd2b7edaf676128c2606e929a5ccdbd337"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7618/magpie-cli-darwin-amd64"
      sha256 "29f99f380648b7779ea6fcb331ac9135d761396046fea002ed8586e4cbf1cf5f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7618/magpie-cli-linux-arm64"
      sha256 "a81a1d1b0d9691902e0d32382d2f451721806a25ddd3da4b767d823d19598a6b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7618/magpie-cli-linux-amd64"
      sha256 "9d82dfd7ba5a668abd7fb1f2f9d1377fad1e5ced660f6e41ea019ff50777cad3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
