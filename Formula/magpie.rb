class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6556/magpie-cli-darwin-arm64"
      sha256 "9940b8b04211ce628aacf2c7b17283babcfcf92f480b249bb40edb483ac5b8e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6556/magpie-cli-darwin-amd64"
      sha256 "f30d82950da82b069d25f3d8716bdc6f6e8b16188ab1dbb1648c72f6aa578319"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6556/magpie-cli-linux-arm64"
      sha256 "e61371e87152f7f5c901e00777f22b7f655b093b71eea38c3410b96026a893ac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6556/magpie-cli-linux-amd64"
      sha256 "c0ba292798f9da85ca024b8898a0cb9360b854916000aec2b14e7d7956d115fc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
