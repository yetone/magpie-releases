class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7898/magpie-cli-darwin-arm64"
      sha256 "4e9e94420e17d1bdc202fb4b213830769dec016c5fcb2ebe3ef15b076f9c8096"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7898/magpie-cli-darwin-amd64"
      sha256 "9ad9f677cdc5f60bf4bd5ea36806e63beef736de555ea4152e5c73dea2c34e0b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7898/magpie-cli-linux-arm64"
      sha256 "3efda2ffb6ba320b5b51221174591eaecb97f5ca76eea29af54f4160bfb36ccb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7898/magpie-cli-linux-amd64"
      sha256 "4d3924d7a4c88ffff134e7fb36a49b66886bbde439eb09842a64101c19a20d17"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
