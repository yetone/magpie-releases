class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6200/magpie-cli-darwin-arm64"
      sha256 "6147ee04f76e8b367226ec8b84d6542876afc90ab579e707ea276a48f11577fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6200/magpie-cli-darwin-amd64"
      sha256 "92627d334532d6c4428c0c8c49da7b1280a95e425026487a6881a4b121258232"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6200/magpie-cli-linux-arm64"
      sha256 "31f670efbe9bb8149c2bf8c18650a2599b07529fa283ce18c9861a84ddd01116"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6200/magpie-cli-linux-amd64"
      sha256 "119a627144208859cb16bdacb7d27cf9b028e271e07ea862b7e669da0bdf1507"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
