class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5534/magpie-cli-darwin-arm64"
      sha256 "dcdd2d8073cff93f240b88fe0b41ad29b0867daea788278cccf11e089b39da4a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5534/magpie-cli-darwin-amd64"
      sha256 "c6f988862687697a4311e3726206ba0195488255557674812e06a3c23d523b90"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5534/magpie-cli-linux-arm64"
      sha256 "c8164e1adbf9617acb0fc5aaaf3ecd7851c492606bd940e1eea9bb60c2093a81"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5534/magpie-cli-linux-amd64"
      sha256 "52749a35484f4dd096c02bdff53d7903d36af01c4c741cda5ace36f4cb6090e9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
