class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7848/magpie-cli-darwin-arm64"
      sha256 "23343464425fc014638cf501e4f49a9e1c314561e3a33739611853eb0c51d70f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7848/magpie-cli-darwin-amd64"
      sha256 "91eb115179493a071c58f4cf97aa7bc265e20cc90ab96cdcde9d603e00add255"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7848/magpie-cli-linux-arm64"
      sha256 "1ec2d7d0ac711b394ce1b5427bd1ef10ebbe4e0bdd74c10f57719df62c68f90d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7848/magpie-cli-linux-amd64"
      sha256 "261e40b545fba9352c263b640a304454f35b701ab554a40b79d38f7d965e9459"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
