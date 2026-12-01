class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5258/magpie-cli-darwin-arm64"
      sha256 "484b517160be3c0822bd2a261417b13871c410db23ca49a7fc06b1a4fd0a8e04"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5258/magpie-cli-darwin-amd64"
      sha256 "96774ea78fc223fae1bbecdd6ba5ccaccfeaa1adc656f1bcc14ae1b9d0362caf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5258/magpie-cli-linux-arm64"
      sha256 "05e8ccf4e304538ea5d77badb472ae5ebb57ef2228bffa732b9ac0b3d7b93f69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5258/magpie-cli-linux-amd64"
      sha256 "e6f478e1e961b6544cc9f1917e628ebefea04c2d5af657bcc1139338c775b3a8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
