class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7196/magpie-cli-darwin-arm64"
      sha256 "f4d06a3c6231145165389900f52da1237b1e1e8f9c92bc2154f8515df9e3faa2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7196/magpie-cli-darwin-amd64"
      sha256 "8df3c42b794c209fa8bd412d7dd0f444805286607d3e1250b3e48e93ecfb37e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7196/magpie-cli-linux-arm64"
      sha256 "2d9b030f70fa44dd408d9d6166ac2f453707746747a32030bbb64f534dbb6124"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7196/magpie-cli-linux-amd64"
      sha256 "48b12b6a9e7460eb75c3cccb74f6cdc45741d1d76d4e92f997a417df159cc203"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
