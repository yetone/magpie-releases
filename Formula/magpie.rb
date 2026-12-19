class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6807/magpie-cli-darwin-arm64"
      sha256 "4d49e0f6da1a04a13a1b9140313923b4323f4fe755673e6a2c39a0c3cdff8db5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6807/magpie-cli-darwin-amd64"
      sha256 "4f59210215829f63174cf612c46362e0f203530a8ba624602d8110112b1ff466"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6807/magpie-cli-linux-arm64"
      sha256 "da7fc75bc14a738f5ac472b5d83c7a6490286c6bd2f2a0a099d655d9c7323a2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6807/magpie-cli-linux-amd64"
      sha256 "fb6f6e6000074ef3e0d61408c0f3df5b725a939695508284be3638dd97b13eb3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
