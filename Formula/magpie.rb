class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7718/magpie-cli-darwin-arm64"
      sha256 "adcc4d265d56b4d9f5c9c9b5bad2a849442be2931ea7c72fe379b76a9a36d4b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7718/magpie-cli-darwin-amd64"
      sha256 "1d1ec444107e03e69e41ebb43a8f4cb666568746f2f081f368e115fa8582aef6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7718/magpie-cli-linux-arm64"
      sha256 "72810532079bfa30ec2db68f6abc446402701151667d1cdb4c7885d6a4c241c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7718/magpie-cli-linux-amd64"
      sha256 "1a73bedb5849aa439eaa608c3206d3ead6ebee824b5e23d698888176c1167a20"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
