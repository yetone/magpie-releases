class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5323/magpie-cli-darwin-arm64"
      sha256 "08ed76277ba6bb43d1f3c7cf41170035ab21ab38d6f2068c969534906aec19d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5323/magpie-cli-darwin-amd64"
      sha256 "8d7aecc5821256767b21837cac84ccf58d9cd224bddeed50c581988a3613d509"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5323/magpie-cli-linux-arm64"
      sha256 "c1b5bad16bbb891e4ffa661b306f1b4239c67ce5667973826c278821ce265857"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5323/magpie-cli-linux-amd64"
      sha256 "0e74d70ee245edab4cc4f5824217478f9d7665392c81351b987f3e658dc7a6e8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
