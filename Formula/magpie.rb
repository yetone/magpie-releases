class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7679/magpie-cli-darwin-arm64"
      sha256 "51cebf9329b0f1d0cdb8b1ac5aabad803113d9e0375f6ed2fc3e92de8f469186"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7679/magpie-cli-darwin-amd64"
      sha256 "db67fae8a30d845cf9fd204e952c1bc6ccb10d62652c2a7fd8b315d2407ab5ba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7679/magpie-cli-linux-arm64"
      sha256 "97de003d708e67b170732585ff3a158ad927dd8afd0da40f31d7d475071759f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7679/magpie-cli-linux-amd64"
      sha256 "5ee697fc03a406c89c06caaba990551a326af052eb2328299bd85bb72649c268"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
