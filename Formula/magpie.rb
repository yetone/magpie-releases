class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7743/magpie-cli-darwin-arm64"
      sha256 "5a62125fbd43291ee4ddb9e06f5daa5415746296286a02d0538d9fc55917f066"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7743/magpie-cli-darwin-amd64"
      sha256 "55097a899823569383c24742ebc6d935f1ee850dd003494e6a65611514daa12d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7743/magpie-cli-linux-arm64"
      sha256 "0262f0ca6cdfdffae30c270076ce0fae36de3f799beea27c55de608c5637dda7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7743/magpie-cli-linux-amd64"
      sha256 "13b16897eb67b5e4eee037ab2841217c0c4f7b32d72b3a671d33877c2ada5b71"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
