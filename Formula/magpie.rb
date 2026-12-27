class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7867/magpie-cli-darwin-arm64"
      sha256 "1ea62dd9e9d7d7e2ee9ee1826b07e2dd7ad925969cf6098a4ba43943ee894a4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7867/magpie-cli-darwin-amd64"
      sha256 "a05eab8f59042650a35dd53a6c9ef93a582fbb6fa9485c21ff85fe251c2ccba3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7867/magpie-cli-linux-arm64"
      sha256 "9004e2615f2512de08e0152cbe68bd84604d447cb7d5852f0e996b9fdad1d570"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7867/magpie-cli-linux-amd64"
      sha256 "3f947f5a2f0d89d1bd57628ccd94358fbbc7e147b357e16e76be0f11813a55c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
