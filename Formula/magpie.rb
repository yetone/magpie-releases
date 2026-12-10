class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6089/magpie-cli-darwin-arm64"
      sha256 "5ec1e99343d8e9336e62aca3b2cbb5bee163fcab35c41c26d6c49e3ab25f918c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6089/magpie-cli-darwin-amd64"
      sha256 "6556a49820a1fa13bc35bf60be6d74e6bb8dcb9d7a4647577500e0d982595546"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6089/magpie-cli-linux-arm64"
      sha256 "d6bb607cfc5a233a036297c964edcf2fe8c4cf6960d9b0fd41a51de82259533c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6089/magpie-cli-linux-amd64"
      sha256 "3c5177ab7a97e6d5bbf56e3c5862d1cfcbffab3b65e379fa476985420dbb83b4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
