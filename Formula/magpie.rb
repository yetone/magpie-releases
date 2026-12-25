class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7624/magpie-cli-darwin-arm64"
      sha256 "3787a2c94cdf7a39a2cf842a933cc912b81fb677c61d8ab9f7e0c9369427f600"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7624/magpie-cli-darwin-amd64"
      sha256 "cab1679538c4dcbe967f6101d7112a73b0ff10956e9e352929507a13584a75d9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7624/magpie-cli-linux-arm64"
      sha256 "78ac7b17fe78c963be64311d0238b379daf5e59827750a1f2f5ce31d6b624d4c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7624/magpie-cli-linux-amd64"
      sha256 "7b9aeefd16a9e24464ab70da5bd4d0108a2f4c8d08782d357d12e31a6defb10d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
