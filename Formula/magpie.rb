class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7409/magpie-cli-darwin-arm64"
      sha256 "ccb18fb7aff4dc031a41bf03aa0b563c22f4b9a9e616835722d079003ee36348"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7409/magpie-cli-darwin-amd64"
      sha256 "a787287ef080ff17bc6bd0c35650f3b5552d71d7e0e75eb5aed0d30abfb1c098"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7409/magpie-cli-linux-arm64"
      sha256 "3f129b802b7dda4e1ff0c872d39ad3e44493b46c21a27a62e93dd3908ea5b547"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7409/magpie-cli-linux-amd64"
      sha256 "1e8ce2f8b8a83341524ca1b53eebab34230e48f3bd54cfc784ce664e9fc70c0c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
