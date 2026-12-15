class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6574/magpie-cli-darwin-arm64"
      sha256 "a466f79330dad27df2916c813f7305d8b165edbf28c813f1313270451538ff8f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6574/magpie-cli-darwin-amd64"
      sha256 "ee09298aad089a1fd4a81ea6a3976ed2599d4360abfbe0cb93e390fdf9e19780"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6574/magpie-cli-linux-arm64"
      sha256 "71b8d67061e41b72fb73f2ca921154efbd8f540a21d31e3e52480fc573dc13a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6574/magpie-cli-linux-amd64"
      sha256 "e986ed81dc4812e75a69d6643e0d92c7036a8527edf7a4b23d37750ebf79d339"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
