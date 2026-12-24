class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7443/magpie-cli-darwin-arm64"
      sha256 "d3bb11f04a2f15c946eb8da32081df88fa11889db03ca0dcacb9bd35f4a1e27b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7443/magpie-cli-darwin-amd64"
      sha256 "36a7a4b065fb802209d522920c518de5f0800330ce778bd59e61f688efb6bd26"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7443/magpie-cli-linux-arm64"
      sha256 "7058c22c4b0b96ab26ff33b5c04f0fab96342cf6722cddc8a837049d28c0ddfc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7443/magpie-cli-linux-amd64"
      sha256 "c0d70c6ceb76d4b014b8523985cd7adbcb9a357f96823381fefdecb95f569114"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
