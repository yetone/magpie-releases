class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6324/magpie-cli-darwin-arm64"
      sha256 "5dfffbcf8a1bca6c6ee7f3fdc95fb35331580a16a931c1815c4357b93329e651"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6324/magpie-cli-darwin-amd64"
      sha256 "810438b26b2be09eeefac1d7f72d85c57518251d704dd4af155cc0f7b6fc9611"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6324/magpie-cli-linux-arm64"
      sha256 "9c9265eaf96fa3a03b8cf9303a304b18eb78d0edea5cff2e94ef6ec13cc44bad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6324/magpie-cli-linux-amd64"
      sha256 "0e165b9033c4ef76cff005f9991757011f76b9f51f3ef0b36cee3505c3ea956a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
