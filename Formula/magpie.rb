class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7682/magpie-cli-darwin-arm64"
      sha256 "01d616fee1a38184856e18e3785f4cdf43e746011d1429111a80089f56becdff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7682/magpie-cli-darwin-amd64"
      sha256 "10ab223721f7ee49aba7cba1fd5bc5d2477d2404ac7867ae00a093956c3db83a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7682/magpie-cli-linux-arm64"
      sha256 "7f9a2cc5486a5cbd6ccfbc6ba2a5ea2c5b576ef037dc7f4a17af3426864cadf4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7682/magpie-cli-linux-amd64"
      sha256 "a0c95f40be39108e76865cbe58511db7bf5d0943c8d12ffcdbe9ccce0a83af6d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
