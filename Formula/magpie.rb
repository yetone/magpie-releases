class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8145/magpie-cli-darwin-arm64"
      sha256 "bb1f0fddb337f7e5a1e2840d1dc4d2b24b9145e920c793adecfbb98b07f0713c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8145/magpie-cli-darwin-amd64"
      sha256 "694ee912ec1f50e112e9ade8c8da276140efe6f93de53dabed2ebf3ee7189bc8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8145/magpie-cli-linux-arm64"
      sha256 "db3bd022f9047726e1a26cbebb6e2bf3b3ae91dc167d79b1e7e3ac1f62656fe9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8145/magpie-cli-linux-amd64"
      sha256 "f68d939ab6fb2f490d1793c6bfe80867be8a859f8c12ab8af6e62f78589057c1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
