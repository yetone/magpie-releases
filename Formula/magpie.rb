class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6725/magpie-cli-darwin-arm64"
      sha256 "60904590a95f9c59d90e7428a7df5bf09ff864ab1ae15882b0c441f4c6637028"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6725/magpie-cli-darwin-amd64"
      sha256 "efc955520d614792cca5c42b019933b7e8b4a5f9264cdaf70c824ea00cd217b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6725/magpie-cli-linux-arm64"
      sha256 "8d53991863ae5b401b1530e52bc5cba4752d04c2a689814e989d3393b0a2e304"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6725/magpie-cli-linux-amd64"
      sha256 "3f5cc12903383dedcb7cd22f1621e02eaceff0b30fe71b70887c5a72da91f9cd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
