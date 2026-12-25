class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7578/magpie-cli-darwin-arm64"
      sha256 "09c15f3a6338cacc052afca0a66a906fc8819d9358892a44a45642da472b51c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7578/magpie-cli-darwin-amd64"
      sha256 "0c23b7f184079adcd5675d2ab0889de4063576e3e09bfcf3f049efa6884d2c42"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7578/magpie-cli-linux-arm64"
      sha256 "69ed4dbf9defb552fa54d0dfb09d30d9d166385bd2be1842dcf1dc0ff658a7d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7578/magpie-cli-linux-amd64"
      sha256 "77daf4c98d1b70286837b9a09182c1829bcd9982c7ffbc9ee4f17549cb297a61"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
