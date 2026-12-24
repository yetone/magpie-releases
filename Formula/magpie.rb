class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7350/magpie-cli-darwin-arm64"
      sha256 "f23ff2b3f97b4d71770cf8a0dfdbab6d2ab3549d30091db3b147ff4816745f3c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7350/magpie-cli-darwin-amd64"
      sha256 "b1cc5a1aabdb710020a49dc4d904ab8f8b0a6fc17e85a215b94bec3e6c038d02"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7350/magpie-cli-linux-arm64"
      sha256 "7a1682d7d70af86189fb566e41661d095fd3dc787a025757cf0bff4a7f0d0edb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7350/magpie-cli-linux-amd64"
      sha256 "ba14395237f58ae2fb60d6cc79a677c6b5e78f5380d213d0ed49b7aad1da1969"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
