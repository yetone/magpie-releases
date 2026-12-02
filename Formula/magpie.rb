class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5420/magpie-cli-darwin-arm64"
      sha256 "9094313b924d4d88eac2ae59f8b8694f4090c68bdb36531ab58ac73be33a0733"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5420/magpie-cli-darwin-amd64"
      sha256 "bc38d674a3ebb3dbd7c4c882f03ae0054200e7642b0350f348cdd180846ec473"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5420/magpie-cli-linux-arm64"
      sha256 "c9d0ae1bcf408ef39e7a057ec99c1e6a94c93e3b13a363015415d9b0be355b5d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5420/magpie-cli-linux-amd64"
      sha256 "c1a30b4aed7747b2e0b119e1c29d90e9af39e6681f08d95769537c66154f9a90"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
