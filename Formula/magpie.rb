class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6875/magpie-cli-darwin-arm64"
      sha256 "8d7b2f13e4bae8c1c23c3e9701730f7063b141e1de84a130ad1c3424e36426d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6875/magpie-cli-darwin-amd64"
      sha256 "fc23b9061b4a665e08ddcd8b8282a99ef26b04d82505397f0f1dbc7eb839be7b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6875/magpie-cli-linux-arm64"
      sha256 "eaf79e3f989778633927e3ba9ac1c392add65fa09cf262feb186c2ebc7a1897a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6875/magpie-cli-linux-amd64"
      sha256 "e4b5af4800d6b2fcd0cc34aac70e451b313c784714505e48489191dfe4ccd506"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
