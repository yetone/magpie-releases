class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5113/magpie-cli-darwin-arm64"
      sha256 "ae02d19c6990a52402f010e65a22951c7c656837f30b9273e9c81629be3eb722"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5113/magpie-cli-darwin-amd64"
      sha256 "e29f08a479583c48436c11bedd7adc3af4398c255ae467ad460bb9789d573eba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5113/magpie-cli-linux-arm64"
      sha256 "e72ea96bdf68e84d3f3dc1df0bf7f16003d3df2eb4a17fb7458854effa105e27"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5113/magpie-cli-linux-amd64"
      sha256 "be46b69ec7f83b1cde41d7911c8bf1e24b83213e48f76e2d0db7df9d41b2b632"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
