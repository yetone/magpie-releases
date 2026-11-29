class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5082/magpie-cli-darwin-arm64"
      sha256 "f980c24912844d8afc498e1537d7da6d19dbd57884cb580c8aaf0efd4f8f08ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5082/magpie-cli-darwin-amd64"
      sha256 "9b85ed3d2cb2c1ce0e123afb6750c0fbecf6d4a9e0f0556543b3e3d29f395ab3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5082/magpie-cli-linux-arm64"
      sha256 "4b96f51e79fe8a2ea9638a08f643a68e431c957c750d54ff559d288355c52841"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5082/magpie-cli-linux-amd64"
      sha256 "bf8cac8860cec09e417e1cbdbf6e67d760e77eddef1c14bf6baa196c9b1e3afa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
