class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6860/magpie-cli-darwin-arm64"
      sha256 "845af6161cbb06fb10c93b6362d0c4703c53c8ca4c68681923bc43ae4ba7ed30"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6860/magpie-cli-darwin-amd64"
      sha256 "7b90b194387b986f8c72500e2de14c9332b80d8d12763866cece46888c627f99"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6860/magpie-cli-linux-arm64"
      sha256 "a65b01ab7f96494060f885560f54da219f036bd5f83bad0b760f186464f570a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6860/magpie-cli-linux-amd64"
      sha256 "38eaa4c21e3e9150305507867e39c6d78db621ef42d5fbe2dccbe5b3f44b189c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
