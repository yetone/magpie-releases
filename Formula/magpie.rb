class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6440/magpie-cli-darwin-arm64"
      sha256 "44aad21013a2983b912be713f43b77454471d107a67f5949dfbc5efc4aaf0078"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6440/magpie-cli-darwin-amd64"
      sha256 "5c270eab945094a7dfe8d8f652dd9970d03c230bcd0db7d74835bbaeb51f7abd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6440/magpie-cli-linux-arm64"
      sha256 "f9a5bfd8400a985d428196abc3d003de55d7b60a354636dd173a9f0f7b5db286"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6440/magpie-cli-linux-amd64"
      sha256 "ca7e817f1cb8f583d0c7f66cc779746d67e15dedd1ab68f1654ef0a0ae823c89"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
