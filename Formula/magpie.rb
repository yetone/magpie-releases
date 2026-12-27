class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7806/magpie-cli-darwin-arm64"
      sha256 "2d0b63f93ae7428cb2850a523318a06c3f997be3ee5bfb50b12d7d3ae7c9dd29"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7806/magpie-cli-darwin-amd64"
      sha256 "4d0e096ac4e5240637d418840042f3384d0b4ba0e01c1fe8e9bde3a67b3e5c8d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7806/magpie-cli-linux-arm64"
      sha256 "7fbfbdbcd8b8c34c18dcfe4b0bd2f4bcfff1009e8097ff3865338bf55d4bdeba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7806/magpie-cli-linux-amd64"
      sha256 "38bfd5f75cfce8c182d475ab84bb10f8f726b3d63e542a74ce4daf5ab0324580"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
