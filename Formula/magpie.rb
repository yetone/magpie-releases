class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6343/magpie-cli-darwin-arm64"
      sha256 "ae49aafe9cdfc509cfb19081dd002d07056f12dc10f6f817cbfac5e1d08ce54b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6343/magpie-cli-darwin-amd64"
      sha256 "7195e67beec1ae7455a5b1ff2253991ca093e6fc11522f7b139aaa3baf291c1d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6343/magpie-cli-linux-arm64"
      sha256 "514fd8fe4aa22040393751603fbd3e4e97cbe700e552663954954289843251ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6343/magpie-cli-linux-amd64"
      sha256 "3ce66179c3df746ed21a83ec3541ac4977151b987256fea85293081be083be0d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
