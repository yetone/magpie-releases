class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6006/magpie-cli-darwin-arm64"
      sha256 "35b74ae8bbfb836ca380b63e5724b4fc2d6731f037e950a8a2c8e765b8ff95a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6006/magpie-cli-darwin-amd64"
      sha256 "07256273a3197560c90f5e1da997aeba4fef5b37864ccf07a1bf5152c7037efc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6006/magpie-cli-linux-arm64"
      sha256 "0632473b60bb290ff6658ec39318808f99dcf41273842561b8ce00838f573508"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6006/magpie-cli-linux-amd64"
      sha256 "663c3580b2d548b86c56284a2a7a17271e5121eb5a38d4be491838a98b1b2ac8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
