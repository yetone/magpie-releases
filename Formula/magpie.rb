class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7129/magpie-cli-darwin-arm64"
      sha256 "79cea5058eefff89dced3369014c0b7dc84bc86d68528da9c6cd78f143cc2aa1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7129/magpie-cli-darwin-amd64"
      sha256 "0bd7be1a25eef7b060e12484e0597ba696d467686597842dc5d460b5c7fc8280"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7129/magpie-cli-linux-arm64"
      sha256 "c1e8b375392024755bdb34ff4dce5b30990e1373b6338fed6f7e929664092ddc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7129/magpie-cli-linux-amd64"
      sha256 "0c4296d4339fda548d8d14d7f98d7821a55ea2de9099913d12930107c8c3975a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
