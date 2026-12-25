class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7596/magpie-cli-darwin-arm64"
      sha256 "250660c6f2e377c7172e1f05c912fe89e636e4a2905c8917e0f9301956a23c1e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7596/magpie-cli-darwin-amd64"
      sha256 "8c19bcd1fa2cf8db8e3eeff82ef5e5c86f7bcaf44b55a9e4694f6ebf3458b3a4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7596/magpie-cli-linux-arm64"
      sha256 "fc204988cf96e3fa6fd9d3d4c046bbdc6d1366009f8c9bd92956c40094c5d4f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7596/magpie-cli-linux-amd64"
      sha256 "a4d7d9eb8b0d139595f0acae80b7981718221744197575b02764c85426335bde"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
