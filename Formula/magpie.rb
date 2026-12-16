class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6628/magpie-cli-darwin-arm64"
      sha256 "b6257d35179556fe5baf1ed9410bb538c4b076a90b01d3c26454c757f6bf565d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6628/magpie-cli-darwin-amd64"
      sha256 "2154bb09b6f48a65aa342ba68870f5224f489bdd1b7f4868f59948071425d378"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6628/magpie-cli-linux-arm64"
      sha256 "fdd8d56a5e38c30596fe606fadf1a767d7187a6dabbc2f3316954904d2cde55c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6628/magpie-cli-linux-amd64"
      sha256 "d25afc6697e6b63ba2c0205c4a7746fc7db7fd782fb656e891125e2cc60ea74b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
