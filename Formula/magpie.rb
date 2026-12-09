class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6033/magpie-cli-darwin-arm64"
      sha256 "d50ee85217084e38df4c14157dabc52379a675eb029476af3732e00e25205c89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6033/magpie-cli-darwin-amd64"
      sha256 "657cf63e9e0874e09fea88afe3ba555726680fdedc3a495644168c5f278ad6d3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6033/magpie-cli-linux-arm64"
      sha256 "1bf9cc0f6d491b774da0440c7fd4118d6696afa79792cab71706d67fd0310c24"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6033/magpie-cli-linux-amd64"
      sha256 "78f5de29481dceb2ebf4886ee801d8bbc0629b94bf2e0068488405367d556acd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
