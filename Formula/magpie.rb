class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6461/magpie-cli-darwin-arm64"
      sha256 "6f8432a582f30082e1c82edbbfb52cefdd9a85918d0b9a87804f082b8c7ab4cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6461/magpie-cli-darwin-amd64"
      sha256 "8d4ede56684ec15079b24238ed20f843ccf8bc748075d3e155e48e48e8748bca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6461/magpie-cli-linux-arm64"
      sha256 "1cbc7b5978e176a00cfba014ce4187700bef5e9dee79537018e647f5c6bfa262"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6461/magpie-cli-linux-amd64"
      sha256 "8b32fcd15457792fe6cb94d3a2a058b1cd6f47679d5dd6656a89e2f2317dbfb2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
