class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6050/magpie-cli-darwin-arm64"
      sha256 "a3cf90ad413aa3f5dcb5635555e48ba7f71e6978debb3a387486b518a0336acf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6050/magpie-cli-darwin-amd64"
      sha256 "eaaf67d3bb896a558a393bd241865e19bca395a9baedd61bb785e04ee2cac46d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6050/magpie-cli-linux-arm64"
      sha256 "c228faa7b8bdf317723a3cea9d94be183a1e5532656f2393e4bd6caed4b3491d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6050/magpie-cli-linux-amd64"
      sha256 "c87956df612a443475a3263401305e568e0387158e2a644495849e2220daaa23"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
