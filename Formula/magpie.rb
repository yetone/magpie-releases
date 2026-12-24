class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7321/magpie-cli-darwin-arm64"
      sha256 "8ec66de5de3d0ada07d1d42f8b52753838c5709bd9b2c5729293d16b719eb5c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7321/magpie-cli-darwin-amd64"
      sha256 "0873e0ac6c17c9a2764c8533a119c911ace0df2f1f3c0c7052b1728039dc5a57"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7321/magpie-cli-linux-arm64"
      sha256 "c8d4d36d82a813dfa29f901416f4fcde5864c8f48aa0e4f65a3622ac3c5a583d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7321/magpie-cli-linux-amd64"
      sha256 "fcff0e1dfe74449a305b83d0f17410f3932c7b7da743a4b00fbf13d59ddc216e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
