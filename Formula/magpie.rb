class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5957/magpie-cli-darwin-arm64"
      sha256 "d2c893253ba8cc712cb13d6e4c849e4559fb5f5f21ae51b3d16fbea16d2df9c5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5957/magpie-cli-darwin-amd64"
      sha256 "93158d9a91758339cd15bc1c372ba97a3dcf1c33eaea82ff7c8bb1b9f69f5e76"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5957/magpie-cli-linux-arm64"
      sha256 "af3cc4e07a75d81b2208c07062ea9fe365c76d928693551bdc5f8bab5f9aee55"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5957/magpie-cli-linux-amd64"
      sha256 "fc71e078362d686755908900ea8eed15e8bc4c53b041c0760db3f864dee44705"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
