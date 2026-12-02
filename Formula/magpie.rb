class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5381/magpie-cli-darwin-arm64"
      sha256 "e8e8c5b6cd36a69112d846843368379018db28bd17c8c969600be1273b546d53"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5381/magpie-cli-darwin-amd64"
      sha256 "03e281ae481e8f85be1cbe9e7d4555c0738ff17d0267f443ce7868e3f1a7144c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5381/magpie-cli-linux-arm64"
      sha256 "95140f95c4d3f6ca704ef9c70bd3656deb8bc2802fb7d72025c49409978ae613"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5381/magpie-cli-linux-amd64"
      sha256 "91c7ea5b214a8d123ccbaf201d73d13a93fd1fcbd00fc9ec9f500bc69c31b5b8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
