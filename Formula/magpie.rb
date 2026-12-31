class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8100/magpie-cli-darwin-arm64"
      sha256 "b44c933cd0a13433c86765438730435df2a87d88918e7551682ced0c5503dfa7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8100/magpie-cli-darwin-amd64"
      sha256 "54fa8b739cf0c834ecf112e18ee7604dc6ac0bca3520835a0a84ff02780930f9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8100/magpie-cli-linux-arm64"
      sha256 "5dc8f8f315308d875eaf3786c310c6465ae99bf5a2c8fdcd98ff70c3fe8cdb52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8100/magpie-cli-linux-amd64"
      sha256 "500db6c4b19789c25dabd19ea7d7a99196d5c05067bf4ef1836696da45e101ac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
