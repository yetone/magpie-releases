class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6304/magpie-cli-darwin-arm64"
      sha256 "a243ed30db2f1d5b79a89817a673d7554efcb841533e77d276c24a5745fdf201"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6304/magpie-cli-darwin-amd64"
      sha256 "cfd05fad55a98dcff74e31e6b6285f0660525b03bed62cf1e922dcc1846d9211"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6304/magpie-cli-linux-arm64"
      sha256 "a923d9f986924c7db1e5b208681619cc9145c5adacd85614ecefe335f3464ac6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6304/magpie-cli-linux-amd64"
      sha256 "7662480b6d6da82bceab50fe39dbe367c96d3b8f91ad5657a787bff06cb9d3d3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
