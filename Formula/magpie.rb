class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5740/magpie-cli-darwin-arm64"
      sha256 "60f80eafc62adc8ae4deff7a6955c9fb91d55a8664ca091894dfc140c0528799"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5740/magpie-cli-darwin-amd64"
      sha256 "a3d777f8280edd6aa74a97d0b244244d56a7ede9b1632a0c6b425a9c908946b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5740/magpie-cli-linux-arm64"
      sha256 "c81a16b60a7423cebcf272a2581cdfb3df8368397db178cc2eee949f5bd443d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5740/magpie-cli-linux-amd64"
      sha256 "3722a638e449ec518012981acdfa3f84e022961918ad7eb4967bc9eed15052c7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
