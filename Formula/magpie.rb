class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7913/magpie-cli-darwin-arm64"
      sha256 "0b5509fd17ca142991a120d649a2f2d4b9a62e6517db61e9ee7117545e545f19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7913/magpie-cli-darwin-amd64"
      sha256 "1f963cd185bb6dad662761674b244e93ecbe661875847292b235c9efdb5aac3c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7913/magpie-cli-linux-arm64"
      sha256 "267610395e2e93ea10b2c9a37a29d5ea6381f31999d361d953e033a83073538e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7913/magpie-cli-linux-amd64"
      sha256 "374cea21695cb5407983882fa86547d9611f855e9fb21ac0b7c2dee631aa2c97"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
