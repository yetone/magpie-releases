class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6752/magpie-cli-darwin-arm64"
      sha256 "f4f4ff3b3570c42c9ec936f9cd9c0a53b629eed3fd99d91e6af6936e9412fb21"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6752/magpie-cli-darwin-amd64"
      sha256 "32c888371cb12d4c5af2dd320f0367fdd8bb49f302d1319a1d8860cdab5f7e96"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6752/magpie-cli-linux-arm64"
      sha256 "70be7220d69e5a0d1d183c072eac6719f4481f82057ed76f1c2b663fc0d35aa4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6752/magpie-cli-linux-amd64"
      sha256 "2edb53eac3854d6aa5f6c13feafdcd41dc03d21f73613e27dfadda5afafa8bef"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
