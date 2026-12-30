class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8046/magpie-cli-darwin-arm64"
      sha256 "79a6183b9204ceadfc607f4f3d91fc09c79876b2d83902b4990abb3138305836"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8046/magpie-cli-darwin-amd64"
      sha256 "6b78ec9bf650b30bdc6252f06c6106f467ba842890df18e55c0671cf56a2ff29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8046/magpie-cli-linux-arm64"
      sha256 "9004a44ac8cc8e4c4e412325e1832c65165569441e0a0bb0c42d2689d6e872f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8046/magpie-cli-linux-amd64"
      sha256 "ba863b91e71042b40c60a4f8f89cda201b03ee72adaf86ee6a0621dbeba9f193"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
