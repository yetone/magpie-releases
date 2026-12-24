class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7514/magpie-cli-darwin-arm64"
      sha256 "2050eeb5521e38b03c9d50a879de3945c11f50cb4d5ec26b44b50bd6afbd058d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7514/magpie-cli-darwin-amd64"
      sha256 "f1639b63091920b3314350af0ad4162cb56aad54368ff6758d088cb5c1c1b6f1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7514/magpie-cli-linux-arm64"
      sha256 "99f537c5a77d165e4676ffb8879b038b1271ee1d80376ef69b6346e38150ea91"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7514/magpie-cli-linux-amd64"
      sha256 "efc9153bef7203d6826fede5426389d96b1dd57742979b411a9404b8127e0141"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
