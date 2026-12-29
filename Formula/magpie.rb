class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7956/magpie-cli-darwin-arm64"
      sha256 "6efe850c3a6c310daf6b9c952fed916512fa4cae3b17b8750aedc4a3789af8c0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7956/magpie-cli-darwin-amd64"
      sha256 "e62fffed4b8e414de682bdcbe6d731b78b386246dbff576c44802166fca1a909"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7956/magpie-cli-linux-arm64"
      sha256 "82531a4b3df66e2524d8c7245090764069cda867467181141e0218cb6bae8352"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7956/magpie-cli-linux-amd64"
      sha256 "c79289c8ed6d5cf576f507d82403d6d017bbae85017f16a4ce1505aa261f43d5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
