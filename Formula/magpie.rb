class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6466/magpie-cli-darwin-arm64"
      sha256 "a0343ef9dafcb2195a882dee8daa4cea9f8ef4362b3dba32e779731fbdd53754"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6466/magpie-cli-darwin-amd64"
      sha256 "c9cedb9911c39c100f7925a31872abdb64b4cb11f957b5a45d6cdc9c6d81c458"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6466/magpie-cli-linux-arm64"
      sha256 "70b1ad9a8040a11a8155a63e768d3780f9c8614805ccbaf1031faaaacd029709"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6466/magpie-cli-linux-amd64"
      sha256 "4068797f8ddb57ac5aa738c776ae3d0581af9c3f2fe4d781046f6da3afe7dc61"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
