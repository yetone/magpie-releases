class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7983/magpie-cli-darwin-arm64"
      sha256 "ce2c5addb52d10d3d593d72f4e3bbafe3380fe122ff800dfbcfdc64084afe6a9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7983/magpie-cli-darwin-amd64"
      sha256 "f62130222f690bbdb8e68d28232aebde936e1f50ca2bcb1652043d19a963c25a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7983/magpie-cli-linux-arm64"
      sha256 "aeee1d5580ca5cdda8f4fe22c1cfea95f5c84368eae6b57b1ffd9bad2a6d1d3c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7983/magpie-cli-linux-amd64"
      sha256 "48e4de68a7e4f29ac96951a43168b809543ab2f0300ef1612ef0300969cc4672"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
