class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8182/magpie-cli-darwin-arm64"
      sha256 "14b7cc1173504dde4498c8dbfb0eedf79256ec4e2fd997ec55ee05fd78c6d3c8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8182/magpie-cli-darwin-amd64"
      sha256 "c904f8a2763a45c09e5706973543921522429e68bc4861a8387a7a18ae822ae9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8182/magpie-cli-linux-arm64"
      sha256 "8cbfd58cd81358eb03dc230e14b7a5a913726ffaa0140813f88a492e2fb509a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8182/magpie-cli-linux-amd64"
      sha256 "c63ff081e7f7d6ef90e3bd880ef0386906382a3f3b5531f30c887f3e0d4f2125"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
