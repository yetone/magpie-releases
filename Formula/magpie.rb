class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6378/magpie-cli-darwin-arm64"
      sha256 "deb6f0aac79d4189748ea4cd97e69b84b7f37649ddc8a0970d59cd530eafc8f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6378/magpie-cli-darwin-amd64"
      sha256 "de2c18bf8d1cca9d3b971546f31ff8a13c7c6f55e75746db77f3d7223eece5b0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6378/magpie-cli-linux-arm64"
      sha256 "b96a95c84297be9ec1ba40d760b1c763a75b3353c4c0108113e8abc35016b15c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6378/magpie-cli-linux-amd64"
      sha256 "89f3fdc17dd617a2c76879cfbafeb77b5be6f488ba75de1cd0829a1c431d6c5e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
