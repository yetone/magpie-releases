class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7835/magpie-cli-darwin-arm64"
      sha256 "b1fa5a5bddf2f2431bc3eb84b2d5e237d1b9ebf6cc581024600f3de8ccb18f3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7835/magpie-cli-darwin-amd64"
      sha256 "ae5a807d3d7a876df4be4b61fb1f28abb702b6b6e5b5824cbf9c4387fae077ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7835/magpie-cli-linux-arm64"
      sha256 "c5dd26230b56193e11095d50ed2ba33f8e35842cb8a62318a31e51c7c36a2826"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7835/magpie-cli-linux-amd64"
      sha256 "a1271fc1ad7da910674ceda038184fc74809653ebf8cdd0346b35982525ceebf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
