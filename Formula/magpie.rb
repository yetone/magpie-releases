class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6352/magpie-cli-darwin-arm64"
      sha256 "a96c09c204333d8dae20a01d2ab7344a0945b1aca12ad68325f26de783b3e13b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6352/magpie-cli-darwin-amd64"
      sha256 "0999d45cf6b3c18378d5839529b0496f0bc574e5cf81f47fac19210936a12d0e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6352/magpie-cli-linux-arm64"
      sha256 "dfeb1774f65fd752efe62f9ed142ff3c4a018ada2ab53be209a8620d45b48c23"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6352/magpie-cli-linux-amd64"
      sha256 "d25c8d678ca107abe1284a9d62dc6839971c7a6305507ff651e53c39b6084f01"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
