class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5704/magpie-cli-darwin-arm64"
      sha256 "95aebe5e795ca76edad935f3de738c03f18a5f3b903d57c1a3e7727fef5514dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5704/magpie-cli-darwin-amd64"
      sha256 "02bd4600fcb48eb0eab1153aef540dc3d425b460deaf42c9254fd42ca4ec872d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5704/magpie-cli-linux-arm64"
      sha256 "689c7364ac07bcda54f59a4bf8f55faf6f3b8ee1d794675ebec8bfd4a686f573"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5704/magpie-cli-linux-amd64"
      sha256 "d14c741df8dfee91edb49489cd3621a304a92e9ab57ec2bd636482a4d9e82a8a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
