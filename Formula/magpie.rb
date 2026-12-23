class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7176/magpie-cli-darwin-arm64"
      sha256 "538ef46eb7cb0de47d0b5f8821ac01e5c4bbd097c7db5d1a89977cec48d001f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7176/magpie-cli-darwin-amd64"
      sha256 "706df9ae8b8d496bff48990ca326737e797c9b7c1fe7bdb0e64cd10715b7ab88"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7176/magpie-cli-linux-arm64"
      sha256 "54916a1210ac29d26d5fd2f6deb866ca87939aef5e58ccab2a8149291a09235e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7176/magpie-cli-linux-amd64"
      sha256 "f1e4ccdc283c673cb3be630ac253cb3ebe00f6ebbba77059b314ff9cd88ecacf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
