class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6742/magpie-cli-darwin-arm64"
      sha256 "96e4a8b340f943b201f13335aeb0e88b4cedcc7de9cd962d2ebc7d4883b245bd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6742/magpie-cli-darwin-amd64"
      sha256 "c17c7099dcda42dca4a56af3049f794599a769e4a9c9eb28e7a7eec9d2375994"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6742/magpie-cli-linux-arm64"
      sha256 "8646cec82fe39e2679ecaeb34170a61af9744f87a3b16e64b257fea7bb8e2092"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6742/magpie-cli-linux-amd64"
      sha256 "bbbefb49ed4db6af7838c0a1cfe1757fa93bc32ac8b11d39ed9e6437483475eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
