class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6926/magpie-cli-darwin-arm64"
      sha256 "3b995de7b9f99c186e97cbf7bb7163942b6689a2fc3e39f44c4b3b832f457b6c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6926/magpie-cli-darwin-amd64"
      sha256 "913b90cbae08b633b149e70c787aaccc696089bef69504939940b2c59fb70dce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6926/magpie-cli-linux-arm64"
      sha256 "c6a0f9381cecc01dff8dcd09b7db5715f077b9220572f1c73587a0994ddef61a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6926/magpie-cli-linux-amd64"
      sha256 "6a39a89253b06ac3eb838ff5ad15cce1079f51e2f5535d0677639c180d56443d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
