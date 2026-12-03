class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5497/magpie-cli-darwin-arm64"
      sha256 "cdb277b6356b1329dc4b754773735b7a63c0f6020d729e5e9d7dcdc2406f1589"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5497/magpie-cli-darwin-amd64"
      sha256 "bfa902c26d95807e9918cbefcf185c73dc08eb8d812a342e0370ac84d4172bb7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5497/magpie-cli-linux-arm64"
      sha256 "47acbb83fc0e0c42ddf94270218c5873210c036acf064753f549eaf43a30d3ea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5497/magpie-cli-linux-amd64"
      sha256 "2fa5f3d3757f93131e8126410f5fc894dcf5918b9ba1da68b80899b73b61311e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
