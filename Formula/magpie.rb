class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7926/magpie-cli-darwin-arm64"
      sha256 "d3118040e0f0e4affa2c5f25d0234e50b8bc528b1a080a8fd1beeefa5f18aedd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7926/magpie-cli-darwin-amd64"
      sha256 "f16e329c0bf227b5cf594079f2847a48118433cc97f402534ef0972a8993cea1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7926/magpie-cli-linux-arm64"
      sha256 "d486a045f15d29c53f688d28f8cc25a3fc9975b3390607df318d0e1ffd500a86"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7926/magpie-cli-linux-amd64"
      sha256 "573ac138b968b709faa92ecc3d90c44b04431b82e474266f900c58c01f52180a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
