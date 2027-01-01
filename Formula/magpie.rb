class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8190/magpie-cli-darwin-arm64"
      sha256 "41621bfcade74d5c05449febddd3cf2f42f19413fd63689a6cf4d2b603976bc9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8190/magpie-cli-darwin-amd64"
      sha256 "386d9ba2cdc5fd6e23e35077b6ee3dc1abf0f28456e48baf7136e180867030c9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8190/magpie-cli-linux-arm64"
      sha256 "0090876ac0d5529540182cd9ac2a07efcb67bd68ead9f9985223158252e10cde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8190/magpie-cli-linux-amd64"
      sha256 "131230deb5c08fdfa71e6b9d86a6fb5277e7944f5f2cd61788d815cf63e29614"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
