class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6059/magpie-cli-darwin-arm64"
      sha256 "8d1e1fc45995ab64fcf027d8861602e6db73750eaceff610cb1ae7f834a183e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6059/magpie-cli-darwin-amd64"
      sha256 "8e3a2bebe1223e6ff3fe9f35928378bea17729097c18b2d40830319bb0c12c25"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6059/magpie-cli-linux-arm64"
      sha256 "5108c2c17aebba1743c2220294da3cdcee02f699c4fbe3781e06ed75315021e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6059/magpie-cli-linux-amd64"
      sha256 "3a1f042cc051afa59b6e9ec85da1e263a7cdc0b68eb1c5fae7033faf578bb4eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
