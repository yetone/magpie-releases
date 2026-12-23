class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7158/magpie-cli-darwin-arm64"
      sha256 "34371010b16b844eb3924441ebfc15d6d059cd81ebd9fa375f3316fc72694862"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7158/magpie-cli-darwin-amd64"
      sha256 "496a141a916211ee2eda99300e7507d655c70d8f9778cc6ca15c5b54377d1304"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7158/magpie-cli-linux-arm64"
      sha256 "951395eb0beecad0729b5ab748a884f22280f7c87e7069eccde2cf5a94cdfe61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7158/magpie-cli-linux-amd64"
      sha256 "f01051d54e1142852d761f305e3a729004ed1be63d6f180aac674940b6f98c4d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
