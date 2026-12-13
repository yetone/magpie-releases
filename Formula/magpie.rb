class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6381/magpie-cli-darwin-arm64"
      sha256 "3f3d610131ac7792a232b09eb98f993dd3dbf0ebad0202626a76e38bbf406859"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6381/magpie-cli-darwin-amd64"
      sha256 "4728843f9e46b6710a7725641c92ea413bb425ffb38d3080d787f7f705c2dfbe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6381/magpie-cli-linux-arm64"
      sha256 "fe732df67115c9897689edf0f1e9bb7fdacaf0fa57ac531ef337516661b73e66"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6381/magpie-cli-linux-amd64"
      sha256 "23f15909363d62cba2ca18e113f010eb74123daa2a4024b97408d632a71f5e62"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
