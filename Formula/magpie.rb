class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5898/magpie-cli-darwin-arm64"
      sha256 "da37fa90c67fee6c4f6c6c374bd3d627d726e3b4d86c84b25a85d43d745861d2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5898/magpie-cli-darwin-amd64"
      sha256 "77e28cfef7127136e3277b2111c343e8e667fec00adbf0ab482da1dd4eda5a87"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5898/magpie-cli-linux-arm64"
      sha256 "cbb8f97fd9de560127a94c5f071ac6b3792df0d662009cf986db9d907833896c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5898/magpie-cli-linux-amd64"
      sha256 "64c6efe13ea209967a775039bcad8bbf8c718274047664d191c2f67f05b87b0d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
