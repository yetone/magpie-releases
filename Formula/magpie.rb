class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8180/magpie-cli-darwin-arm64"
      sha256 "ee022ad80bfac44c839f694aa5b210606f04f4c44dc7bf3cc0586411c71b0a33"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8180/magpie-cli-darwin-amd64"
      sha256 "d0420e463b36a137ea17c59aca3158abc05a015f38447a105e8f9c0dcd2b9ac1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8180/magpie-cli-linux-arm64"
      sha256 "c6bcb0794a0ab4c1d01304961a7a99126cd62708711ad6729e2c5a129ef94b2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8180/magpie-cli-linux-amd64"
      sha256 "e50bb643f9ec037a5194391ad3ed27c3402d4032f3b6f432f33a36738b51ca4d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
