class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7015/magpie-cli-darwin-arm64"
      sha256 "66e89d36ebf31503448734462ea554f71c6f0cffe5675642b678ec0642875599"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7015/magpie-cli-darwin-amd64"
      sha256 "4fc9d69c911553d02ed0a410351cf8fa05c337d4684017349b03186b425e282c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7015/magpie-cli-linux-arm64"
      sha256 "aaad1acc7a9b3dca0e4a002f6656a57f9a66fb9bc455f5653c218625be9b52ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7015/magpie-cli-linux-amd64"
      sha256 "a4a6e3da36b051f7e00e84192c6814cf97f8ae0b6b67d75ce367f2eaeb0e9696"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
