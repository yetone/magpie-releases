class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5901/magpie-cli-darwin-arm64"
      sha256 "807aa54673b09fae18d1b26a1120a83b73b982f50160ba7644a0f7ba759638ea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5901/magpie-cli-darwin-amd64"
      sha256 "cc314923b5f511539dd81373c6bebc252148bb745e7584220937248b64fd58bb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5901/magpie-cli-linux-arm64"
      sha256 "3cf9d6f1e8cc1eaa6e9cf16d82cf1e88bb220cb725fad084e641bc1edd269c07"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5901/magpie-cli-linux-amd64"
      sha256 "4a8b8264e18aa102bb9c203cd163984c35f4f8ab64ca552e8ce84920d0629f94"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
