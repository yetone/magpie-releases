class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8020/magpie-cli-darwin-arm64"
      sha256 "7b294b3106e9c3a810114c78e4af2553fcccebe84ee5c032c9c575928f1598b2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8020/magpie-cli-darwin-amd64"
      sha256 "3906571c9edce21e07477450df6a7c41f4087c741c32ef81f35bbdad546933a6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8020/magpie-cli-linux-arm64"
      sha256 "cb035510de08649e8785e4b2f250ce243dd8dadc397d389c552feaddeca1a6c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8020/magpie-cli-linux-amd64"
      sha256 "57d993a8292c8c345509f70c32e1544cdc1cae7c5153ce2f5ed74c7bba7165e9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
