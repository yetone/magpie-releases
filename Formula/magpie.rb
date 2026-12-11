class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6163/magpie-cli-darwin-arm64"
      sha256 "72de6db75aa98868e1b16d7a8a75427b11f39e7597f55044391334422609c9bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6163/magpie-cli-darwin-amd64"
      sha256 "77f08c82e04872e548464d162b48552e0c6425a911db529161178310a2f07cc5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6163/magpie-cli-linux-arm64"
      sha256 "143c3ce0cb0edb3a91675762bc383a688ecaaf37ed20651c5f5fe084f9472e1f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6163/magpie-cli-linux-amd64"
      sha256 "e22fad8844568b65460f510a4b1f72c3defe51a632d5ea2759a108456941d433"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
