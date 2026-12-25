class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7641/magpie-cli-darwin-arm64"
      sha256 "cb12944011457cbb26b399b70d095c2996bd80a96927d33ca87290d10ed4d739"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7641/magpie-cli-darwin-amd64"
      sha256 "0d85c3adacb9c6c0431bdcf2bdcaa2bc22e61d5b8cd91459be013bb4c6f5d5dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7641/magpie-cli-linux-arm64"
      sha256 "593fe48c8aaea63c794bf3fe2954367ba94fbabb6c2deae9b5a1aca2e5e7781d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7641/magpie-cli-linux-amd64"
      sha256 "8a686bda8cb38cc81d243828d91af31fcf6f746e374539ebd9ad9774d73a3f5a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
