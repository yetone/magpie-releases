class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6563/magpie-cli-darwin-arm64"
      sha256 "f88efe4fd4cad4917fd264355d38efe90c7a2026026f28c12e5e5ad9b61e7c1a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6563/magpie-cli-darwin-amd64"
      sha256 "68f20b82f5d8c23bfd0ee18866f54f4f25fee0bb9c8e95b368a1fe3422852bbe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6563/magpie-cli-linux-arm64"
      sha256 "75e6ff4f2ba7cb0362e83acfe4a3e655dcab1cea357664b53b7335db78564b7a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6563/magpie-cli-linux-amd64"
      sha256 "ef5392ffce682c09fc6cccb5fb03dd9d65ab35a17077018f31579ad346d4a456"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
