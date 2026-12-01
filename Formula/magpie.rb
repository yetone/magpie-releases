class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5247/magpie-cli-darwin-arm64"
      sha256 "444e6474aedcf375341c733f32f40d232cdb2a81a3cc4f0fa9f1bd790b189ff2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5247/magpie-cli-darwin-amd64"
      sha256 "3de54eca6650562ef3b70452b1dae54445ad7ccc9cb3df2c341c8706f9552843"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5247/magpie-cli-linux-arm64"
      sha256 "a6c8b0268352365f044110171e4a127cf188a27c25432ca59abc1891e059be7a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5247/magpie-cli-linux-amd64"
      sha256 "76d93455c72e5d804135a7c27f8a1327723a47d0637b5280f040c60178c63a59"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
