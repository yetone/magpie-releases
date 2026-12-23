class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7142/magpie-cli-darwin-arm64"
      sha256 "16ecb3a4600564acdfd0e8cd9e6c4311864d9fd335daa478d1746bc18ad0174f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7142/magpie-cli-darwin-amd64"
      sha256 "3fbd3f3202030785a698929bed1d9619b3ceeb8c587db2df17ec8dce622c5cfe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7142/magpie-cli-linux-arm64"
      sha256 "a08642c8bc379c96123230e290703929c33f81850d05d2e56a6e2ef25c30dfef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7142/magpie-cli-linux-amd64"
      sha256 "55e492cff4de34370dd3d6aa940c5e9de06ccbaadf74a608c962facbdc072609"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
