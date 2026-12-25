class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7580/magpie-cli-darwin-arm64"
      sha256 "ba8cd558ce310a14c1e1ead1317670f6c14cafa0129d470cbb38f4799201b97b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7580/magpie-cli-darwin-amd64"
      sha256 "4e14228dae2ec8cd54b2c7041a81bb4595531ba6d1e7b781d6b8805f68b4b82f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7580/magpie-cli-linux-arm64"
      sha256 "b1216c7f3feb34e140831c7646942ddd88ee22f432c9c0800dcdec359b68db63"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7580/magpie-cli-linux-amd64"
      sha256 "9793cf83d95c7816733333032823a7f0af352cd8faac71b7d692dcbe96618e3a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
