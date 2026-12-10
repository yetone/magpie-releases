class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6082/magpie-cli-darwin-arm64"
      sha256 "810747e8a8a15efbd410596b6f306d1399733ee29456171e85dc525a274818bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6082/magpie-cli-darwin-amd64"
      sha256 "407f01d977a27620b074fa44a04a71275fe5a8e0f0a93c0c9ccbfd8cda9a1166"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6082/magpie-cli-linux-arm64"
      sha256 "d91e4daf9511539987cd5ed74b39fbfdce93627a5810aafb1a3a027afd6e22e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6082/magpie-cli-linux-amd64"
      sha256 "ddef19674e60f03086376caec9882244f35b83e2993243f066514efabd27037e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
