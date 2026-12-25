class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7598/magpie-cli-darwin-arm64"
      sha256 "f4f8249a654eecf9229d124c2aa59715884b907513fdca234fd3f798cd8ebf8c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7598/magpie-cli-darwin-amd64"
      sha256 "a1927852a84afd860340305d894c73d9a16fafe3ed4e6edd8c58c94058e0c86e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7598/magpie-cli-linux-arm64"
      sha256 "a18becd3fa2606c057f208eb6798391d59c22908d7c5b3b65c6e45844874bd36"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7598/magpie-cli-linux-amd64"
      sha256 "8c48731520d7784a2b48c005c454a6645dacdbf0aa498725be98710a00d3fc46"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
