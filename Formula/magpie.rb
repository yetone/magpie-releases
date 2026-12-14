class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6473/magpie-cli-darwin-arm64"
      sha256 "c1bc28a2590297d793f9cb0b97ee38e4f4dc725ce2af3aca73c10366380cece2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6473/magpie-cli-darwin-amd64"
      sha256 "ade6d4434e72a73f33f69f63f4fb11d9181d03b57c1df61a4a9710ccad8275b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6473/magpie-cli-linux-arm64"
      sha256 "563b6a892d43c4e95480a77264f5428a4698b00c8a27d9b51b8fc1e53da11bc5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6473/magpie-cli-linux-amd64"
      sha256 "fcc140c2e860a5525cb200c6e2d4df7d7fe48866b92036107b0d4d1b9e3e3f6a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
