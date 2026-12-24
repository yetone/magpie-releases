class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7354/magpie-cli-darwin-arm64"
      sha256 "c58878c3b1abda3d736af62b13b0d84e561aa1003f602a2fd37d0793bd0467d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7354/magpie-cli-darwin-amd64"
      sha256 "d66828506d3139d8dd5747c56613ca40e4f8ff1e8d7cb1817a8bac588ed39452"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7354/magpie-cli-linux-arm64"
      sha256 "aba0cbe450a9b4cbbd62b7a3f4024d90dbf302a340eb2e906ca27a0c6f54b30d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7354/magpie-cli-linux-amd64"
      sha256 "c0c9d8d7e05077f1f6c7af1784999cae5beca6685e5f8e4a20503aa8c5d996b3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
