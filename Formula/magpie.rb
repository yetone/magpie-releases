class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7830/magpie-cli-darwin-arm64"
      sha256 "8e27b758984a41cb49306b883bcd8fe158e11a9fe9f69abc2d286fbaa36e0cac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7830/magpie-cli-darwin-amd64"
      sha256 "706900da8245419dc8a2ab7fa1ad04f2315e4b53365d180e407d36c24bd870ac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7830/magpie-cli-linux-arm64"
      sha256 "72396126ab2839f70164d7d96f7bb9a4baf76711b772c4daf2fc4e4633801005"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7830/magpie-cli-linux-amd64"
      sha256 "52823fb07ffeac6daeeff29f3985290da212f90402f9f78aba1fa34d2d1d8b35"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
