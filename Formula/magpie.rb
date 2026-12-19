class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6817/magpie-cli-darwin-arm64"
      sha256 "b5bd23e9a22a67d67577cda1938a592254587028930421bbf4d6d6f610401722"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6817/magpie-cli-darwin-amd64"
      sha256 "7ed3b8d94e2d06fa52563b4d7e3c909b1a96226b1bc63226982267ee42dd1cd9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6817/magpie-cli-linux-arm64"
      sha256 "f38c9fed07588f5a9c22389168606f02d38b772b6fa77f0c6ce478e7e383fcfa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6817/magpie-cli-linux-amd64"
      sha256 "73dce810b03a4a78fc99d9328b760f3391e9342087392f7cb0d4f5b0982ba871"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
