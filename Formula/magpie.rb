class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5193/magpie-cli-darwin-arm64"
      sha256 "7e65b8a7645990949450f486341557719bb5744305f51119d8d67ebaf91ec534"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5193/magpie-cli-darwin-amd64"
      sha256 "3fe54dd0a8c5b3a0f43c47449dbed8020097a56c79b6f6c616d5c9c628785681"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5193/magpie-cli-linux-arm64"
      sha256 "905ebc113a663dba208cd454e0c94593489ca45d3387ed52856e6e29cca1aaec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5193/magpie-cli-linux-amd64"
      sha256 "292d54f8b2c71dfe6c486108dba125f0c45ffc15eb4398062643f30dc3df75be"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
