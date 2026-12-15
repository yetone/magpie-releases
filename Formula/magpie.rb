class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6546/magpie-cli-darwin-arm64"
      sha256 "02e4d1929db53e3d4655b5dcfe53f7ba8e670e0f20844770f157492dc67ad999"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6546/magpie-cli-darwin-amd64"
      sha256 "fa4573139f42857512e32227a4e8c20622a1fd01fd3cf26a196e426f22acd6c3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6546/magpie-cli-linux-arm64"
      sha256 "ed0581eed2a6877a59d35ada454c81eb1adecdcef0701bbfa950e17e8cc6fcc9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6546/magpie-cli-linux-amd64"
      sha256 "afe1846cac239ab5a05b119e30f28541ae1a19180e19cb927afbeb63a0942e31"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
