class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7841/magpie-cli-darwin-arm64"
      sha256 "11727f5f7ff804ba71f540a99a7f389d8b114f97f31a056b95122362c023419c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7841/magpie-cli-darwin-amd64"
      sha256 "0eec9ef30fc4937b68a5d64bc52f2d8b7aba09bba9211ee62e217f608267863e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7841/magpie-cli-linux-arm64"
      sha256 "46aa04bf1fe6c3271ed2d998ed75b9b8dfc301478e1ace8875a33c245ea3536b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7841/magpie-cli-linux-amd64"
      sha256 "4d4bf1fe9963bfa72a154fd85f70d80d0c13903f6e01a5ac9a3b72a65fa210c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
