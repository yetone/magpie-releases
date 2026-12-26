class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7767/magpie-cli-darwin-arm64"
      sha256 "c24e1613c26e6a8099337a9914b99662664a00528c11d4288a7d9aaf4e0b6211"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7767/magpie-cli-darwin-amd64"
      sha256 "a7013a55f1afb2ebb28e17213f94658fc7b1c4883e2480e1d2c7ecefa3f6d148"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7767/magpie-cli-linux-arm64"
      sha256 "512ee3e872147cad38a8b47e0b9245c5f096d74b4800c522afaeba3ba617da41"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7767/magpie-cli-linux-amd64"
      sha256 "234fc27423d271b4af3365098278c2f22504c4c6cb1725876e70456046ce1f23"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
