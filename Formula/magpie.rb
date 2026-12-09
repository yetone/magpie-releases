class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6005/magpie-cli-darwin-arm64"
      sha256 "b7fb38a1e22f01c4ab84b6dddd6bde846dbe1f9e9a2cd133de0bea8ea85c1993"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6005/magpie-cli-darwin-amd64"
      sha256 "8fccc5687ff3083f6eb5a41baa8f6bccfaa3b4dfde239780e03bafda0b731496"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6005/magpie-cli-linux-arm64"
      sha256 "77c115ffa38d21b08ee7fd83dca4477b6d22fe602416f3f1d72ad703f5dddb18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6005/magpie-cli-linux-amd64"
      sha256 "aef19eee01ab1b46af42e6f5ef634d4b553a9d92a3f18e5f60f24efe44e427e6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
