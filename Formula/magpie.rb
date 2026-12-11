class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6262/magpie-cli-darwin-arm64"
      sha256 "d8edb5684b2338617614a067a6c23655813ce308546efc357c1d20117bc97ea2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6262/magpie-cli-darwin-amd64"
      sha256 "a332a3b34d89c65672641a362dc863a1ec53dfec4e8b638551891bcf836a07b8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6262/magpie-cli-linux-arm64"
      sha256 "d6b52ade7580251efb8ba09f0a01ec39d1ee4afe2e0790617c8b0ca51a0a8520"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6262/magpie-cli-linux-amd64"
      sha256 "0d8e1e26a70953976d418fba0432b34c459f20481338dad6eccdf7d7ef179128"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
