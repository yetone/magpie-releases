class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5103/magpie-cli-darwin-arm64"
      sha256 "c678c38043ff03227d9b6dd3491313ca8c6275956f4a9b8aca5257690781ff9e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5103/magpie-cli-darwin-amd64"
      sha256 "e907363a8e00a8dab6c89c8c91e5467fa6af4cef3e64035bc92d88c64ecfb77e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5103/magpie-cli-linux-arm64"
      sha256 "eb66c5c8396bcc3829f9f769e940ad4ade36d62b2ce0f81a5339384067e6bcd7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5103/magpie-cli-linux-amd64"
      sha256 "5be41a80d180225baf21f720a9433df5ac04947954c558bc6428e915beda3fcc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
