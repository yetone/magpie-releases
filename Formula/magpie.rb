class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7162/magpie-cli-darwin-arm64"
      sha256 "f8ce0c87a2c7d3eea18583deede456c7b1ee9cbb4e617dc6367f88e4bcb10dce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7162/magpie-cli-darwin-amd64"
      sha256 "b15b32845d42ef568d3a083217369c3f2e3c2186527882227102c1563a6a89c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7162/magpie-cli-linux-arm64"
      sha256 "8fc57820d9458a03460b6a348163dba0308e3caafe787a65c1a88e84b10241ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7162/magpie-cli-linux-amd64"
      sha256 "04627a2575b4399eed73556fa6c1782fb81159504423bee51223d25d88e8c3e3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
