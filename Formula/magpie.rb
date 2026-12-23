class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7174/magpie-cli-darwin-arm64"
      sha256 "5e6dd29fc7a0670caa18310e19651c68f79d12b5bb16955d884b98824ae52621"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7174/magpie-cli-darwin-amd64"
      sha256 "df98d60f6f8d85fab82d4ed6d31387de37853403f8bdfa9cdbdb43c2ba76d139"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7174/magpie-cli-linux-arm64"
      sha256 "fbdc189083db66f242dc0e2a79649fb9eec2c74aca173c361ad566eb83d1ca15"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7174/magpie-cli-linux-amd64"
      sha256 "27b6763f4bde4c03800c2d5a3d558e64db8e29a960859223b0b3d87b12b46b62"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
