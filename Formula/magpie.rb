class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6814/magpie-cli-darwin-arm64"
      sha256 "e12d9e6cc8858f9ca5623eac7e264b699f0983b1ee8c3574baa3db759b10cb2b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6814/magpie-cli-darwin-amd64"
      sha256 "9246a14ef025cd3cf94114b183b619ec70ea02af66cb51069eae47dc8bf0bde3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6814/magpie-cli-linux-arm64"
      sha256 "7bebddef416d4a0a2062680a4b0e8cf95103c45e4895332d55db3383432da986"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6814/magpie-cli-linux-amd64"
      sha256 "97c57b60abebf3d76477a646b86515989462caf43eb4a77cbfdda4773463b7c0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
