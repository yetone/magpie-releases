class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8160/magpie-cli-darwin-arm64"
      sha256 "561655253fba420ffb8a0a766b2cfc538d06c932490551fa1e97fb30f0f415f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8160/magpie-cli-darwin-amd64"
      sha256 "883b9a57d005848367dd1db225d16a9afd86b9ce9656d95e7a2ef45774f0cbf9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8160/magpie-cli-linux-arm64"
      sha256 "e9347767abee3ad470e73e2d47fd785993abde046eb7cef2b9db3fdc14759938"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8160/magpie-cli-linux-amd64"
      sha256 "51c9715de4261f2340331d66881a2be1dbd7ddd33982e9e425e22c45de166560"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
