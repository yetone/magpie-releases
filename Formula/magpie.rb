class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7289/magpie-cli-darwin-arm64"
      sha256 "9bef603e02de7f17cfc05af83adb43657e99a5ea1b0180bea88fcd667a1ec4a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7289/magpie-cli-darwin-amd64"
      sha256 "d402d2b221c57ea5e8ce49234ee86a0d6596534ddc6ecf55a4481966e031140c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7289/magpie-cli-linux-arm64"
      sha256 "361b8ffa27c49950da83e43a7e1f8ede31809dc48b4c9aec3341df9b4381551c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7289/magpie-cli-linux-amd64"
      sha256 "7b091563f6deeea57eae9527037340eb2a2bdd1cd76416311c6a6e24263c5a55"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
