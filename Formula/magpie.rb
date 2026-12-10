class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6114/magpie-cli-darwin-arm64"
      sha256 "51261144a3ad04ad179b4483de4eb701bb22ac3a61ffe7e0f6ce46005c204f0e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6114/magpie-cli-darwin-amd64"
      sha256 "2611cd7bc6a42539c6bbda92261616c5a013fb0bf0f04d2a21a89351030bac93"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6114/magpie-cli-linux-arm64"
      sha256 "4a7b2c327234141e819e701f9372474f69a6c6c21e7536162ba36919f09a1017"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6114/magpie-cli-linux-amd64"
      sha256 "30c6367bf80146d1b0b576def2339b073c798a1ac1f01c514e8095ff59158e7f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
