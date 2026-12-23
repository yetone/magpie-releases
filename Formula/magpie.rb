class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7257/magpie-cli-darwin-arm64"
      sha256 "a907794f66f59420c39dca726ff54b2695246c96e549831c2882d3cd0498d9ea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7257/magpie-cli-darwin-amd64"
      sha256 "d2526d0d879a96fc78938153e257a104d973ed116ef7931e4018bae48bd80fa2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7257/magpie-cli-linux-arm64"
      sha256 "25652a632495adc57120087697c5f103114545e9ec6a348162274307b6144efd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7257/magpie-cli-linux-amd64"
      sha256 "f813e51f640ab3833b56ea78feb12bdc1d718564447cb831fc93bfac4df6bb8d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
