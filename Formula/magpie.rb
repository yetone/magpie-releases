class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8086/magpie-cli-darwin-arm64"
      sha256 "c987e42e6ee12f19058b61953a2795bd4f9ef13e942a9bfb73e5027369ad2be6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8086/magpie-cli-darwin-amd64"
      sha256 "6aa4341522c06021e933713a8624bc7cf5fd3f8120c85243ed5db79bfb75ac21"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8086/magpie-cli-linux-arm64"
      sha256 "1043d5ee5ce072602f356815225f01e4ef0b8dc2e6fc899eb6f52d5bf0d8a54c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8086/magpie-cli-linux-amd64"
      sha256 "539fb3cd7da381d5c86e752d2218e5f97ee2528df66ef1df366c0f85f4acf728"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
