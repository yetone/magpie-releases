class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6858/magpie-cli-darwin-arm64"
      sha256 "f0b0b9e572e1e92dbc48ff4740445a56c1af4dc11e96a572862a91263ff27b3a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6858/magpie-cli-darwin-amd64"
      sha256 "7c0be3112274d604511ecdd406557f231f25036fc198c2a9a22c1e94e1f719d3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6858/magpie-cli-linux-arm64"
      sha256 "14383aa3df9e14b5dbbe1b23a5b728faad7581205c7a4b8c0820c7397ba7ce2c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6858/magpie-cli-linux-amd64"
      sha256 "7ccd7d8bedfabcc0ead9e0102ccfe69d09bf958466c933951d265d79be96620f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
