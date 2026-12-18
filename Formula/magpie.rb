class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6697/magpie-cli-darwin-arm64"
      sha256 "2f0793493560fcb482ab1ed11a5f06779ca7ffdc420fb56de7a9b814bce52d75"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6697/magpie-cli-darwin-amd64"
      sha256 "fc04ba22cd3c3d6224d51c767f9b83d1c18561848f7862cd4465250bebb219fd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6697/magpie-cli-linux-arm64"
      sha256 "3cf12fba6d9926ddf8dfb4b3e71dfca637447b12d096f054b063f49c9906c7c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6697/magpie-cli-linux-amd64"
      sha256 "55005d0b1de98b68c3398d4ec35a02541d6ce4c95726fb483150fbea05a62619"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
