class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6662/magpie-cli-darwin-arm64"
      sha256 "5feba1621304e96de6b0ab25b75eb3b450b3b239d5d79ba8913c4ca16daa2ef8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6662/magpie-cli-darwin-amd64"
      sha256 "bd4d62f3609324b6319f9dec33ecce9be9aff5562ab9c41db1ae50aeecaec819"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6662/magpie-cli-linux-arm64"
      sha256 "aed4e61e3cb30eb57ce66868c0292e3864811638991b7795561ac44c4bd01620"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6662/magpie-cli-linux-amd64"
      sha256 "9cb3e1501f13ca4ba51f9c22d551ef6a269298c0bf7612b91792ab5d6f344f5f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
