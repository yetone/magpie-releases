class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6690/magpie-cli-darwin-arm64"
      sha256 "98fc5d2ceea3b76801aa0bb9a7622ba11fd88365f08bf71cfebfed55f1c239bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6690/magpie-cli-darwin-amd64"
      sha256 "31bcfb95c0dbb5328566f658f433bbcacd4396f0eeb980545b3ea847670da2cf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6690/magpie-cli-linux-arm64"
      sha256 "9c295c8362388c5d6972927ea60ff535c0d90ba03d5a834495381e7ccc87ad9f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6690/magpie-cli-linux-amd64"
      sha256 "e144176639fecf055be0800854975929f74f31424f3215950e2deee842980cd5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
