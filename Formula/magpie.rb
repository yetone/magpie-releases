class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6385/magpie-cli-darwin-arm64"
      sha256 "d712e591e9b9068d9fe8ad62eff33fde9434143ede728a436431ee877232e184"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6385/magpie-cli-darwin-amd64"
      sha256 "98d05bed9f68db3350b5bac16b31dadd3e402445cebe41a32d76b2b7efce1a6f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6385/magpie-cli-linux-arm64"
      sha256 "1dc87b9a825b93483070face9e2fa68d034791ad7b70fcc724130c347ad60fb7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6385/magpie-cli-linux-amd64"
      sha256 "3bb1514b269b5f6365e5ebce79aee02878c7515e5fe68017eaf56b43c2590ee0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
