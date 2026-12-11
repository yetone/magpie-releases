class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6265/magpie-cli-darwin-arm64"
      sha256 "b20021805b68105cef72d66e42b5a4084bf219a56993acd9b4a66e295b1c9d80"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6265/magpie-cli-darwin-amd64"
      sha256 "22d56b25fd587aa3dc68efcb5e2f2cdc4f5816479720210766362b3ede4e6258"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6265/magpie-cli-linux-arm64"
      sha256 "8a8df2a6a378d0e70a2edcff6555051acd9f002cd68c2690a217a973ae0e3d53"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6265/magpie-cli-linux-amd64"
      sha256 "d78e82f09187150ad42ab2bacf7352bc89cb5d838c6577ce6e4c4912373cd817"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
