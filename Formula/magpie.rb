class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7840/magpie-cli-darwin-arm64"
      sha256 "242a99af42bad2319bdc23af7e2dbf6c9eb7da6645e73b458cda090a6065e95d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7840/magpie-cli-darwin-amd64"
      sha256 "eb701c196237492f209cae987e9c345cf8ef90d5628e636931685567a5fd804f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7840/magpie-cli-linux-arm64"
      sha256 "02067fa18049448b67d1d08e86cf36daada30157aea4aea562cabbc015ab849e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7840/magpie-cli-linux-amd64"
      sha256 "c274cee2eedd8e332342563184f60043dc4e4467090c2e49e0164d6c64113f02"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
