class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5378/magpie-cli-darwin-arm64"
      sha256 "6b41768b9a682d72731321c1bf20d400a5036e86cd79748767bcd81e292d57a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5378/magpie-cli-darwin-amd64"
      sha256 "b1b9cd4975899a47c7846c2bf70d4bbc132fbd7e57806ab458c223af02ca2762"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5378/magpie-cli-linux-arm64"
      sha256 "70eb6f5794c3bc9e54518fa9b65f762454c2a6f71b987f095825efe00b77e6f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5378/magpie-cli-linux-amd64"
      sha256 "0f546bd59ac59c2d134659cbd9d8402f57f8a2d3807aecca7ba47e3002b6333a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
