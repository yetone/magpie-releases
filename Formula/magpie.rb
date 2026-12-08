class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5973/magpie-cli-darwin-arm64"
      sha256 "d425539a024fe5e3a02106280d01998dffe0d6c629511091e6b2cab57e003d0a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5973/magpie-cli-darwin-amd64"
      sha256 "1a116638ed0fe52e15ce23429bc6a5e87982b273d7c4ea0d72a500fe2256b0f6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5973/magpie-cli-linux-arm64"
      sha256 "4f0fb97720620c6732ae8d46be3b504074cec59dedc07c2142532108fb25bf15"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5973/magpie-cli-linux-amd64"
      sha256 "e93dfd3a48c93e32a2aa41617b80d424c3e7b24e5c2952015ecb8d1819017b8a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
