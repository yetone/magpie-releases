class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5603/magpie-cli-darwin-arm64"
      sha256 "5c58c291132bf11715fe385bcd2cee04b95724e3cfc4db2e107dc1cbb3d52ad1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5603/magpie-cli-darwin-amd64"
      sha256 "7d31a5aa025da35e2224b9301a8e687b941fced6a4ca9cae489831c1d046a1fd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5603/magpie-cli-linux-arm64"
      sha256 "7154d89281e8d5fffd33f29a116ea61cc45ea88e2e80feb294a896ea9e6f7bc5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5603/magpie-cli-linux-amd64"
      sha256 "ee390175fe2a770b6423df4f20dbf8e13f42aea08f1722c54943fde39de8089e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
