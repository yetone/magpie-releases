class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6774/magpie-cli-darwin-arm64"
      sha256 "501b08cf7e5900afa54112f15e11b2b6bb2ccd1fda87ad38e1a4e533c0cfba66"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6774/magpie-cli-darwin-amd64"
      sha256 "386dba0c8deda5afca3686e2842145bf094b18431a69dab278ac8ff5a23be2a1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6774/magpie-cli-linux-arm64"
      sha256 "7b4d226cfb5b6b3b5c4a0567494b7de491e98092579464e599b2e50177ce413e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6774/magpie-cli-linux-amd64"
      sha256 "7a0b371087426a845df2db2e839725934f2881da1c993bf6f39b78aa962dc8d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
