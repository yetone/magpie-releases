class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7023/magpie-cli-darwin-arm64"
      sha256 "1d118a3472f246b58fe7d64305c468db242d16adfe89616c0a0e42512a32b03d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7023/magpie-cli-darwin-amd64"
      sha256 "f7a97099f68bf09d1500e95f585ad407de12494556d84ac5d2b27bb402636bd5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7023/magpie-cli-linux-arm64"
      sha256 "95f8243e3dae999a041a9f993715e33048c7fc90c4f1cc08cbb5da6633578fdf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7023/magpie-cli-linux-amd64"
      sha256 "65dd96249affcade430c8c06ce4c381344cc532af41238603a5fae11003d236e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
