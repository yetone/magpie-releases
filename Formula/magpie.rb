class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6946/magpie-cli-darwin-arm64"
      sha256 "e368888318eaddaaf83037ea4b3157519057ceb39f43f03a13d76a140ca37b80"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6946/magpie-cli-darwin-amd64"
      sha256 "7093403699333e6893286fb652b42db77631a30342bd2bff971f8779c6d7b9bd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6946/magpie-cli-linux-arm64"
      sha256 "9a61d201a40e2faa6a32ed5c4ff4b437cd46065fe70941133abff8d6870bafd6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6946/magpie-cli-linux-amd64"
      sha256 "6ac12a4911e9da86d139b0cfd5c9f57862a2ab631c39e4eaca859087d685e4e7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
