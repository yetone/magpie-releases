class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6529/magpie-cli-darwin-arm64"
      sha256 "062869bf88aa4892e40391577c6e9db05b74ce2cfe739b7e08970949faa91cf3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6529/magpie-cli-darwin-amd64"
      sha256 "4676194613efefcea4fc067bb6e527715bcb91617e5825eb60d56e4a5c73dac0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6529/magpie-cli-linux-arm64"
      sha256 "8c4dbc7ff1c21bf3de1a7442862466c87789f8af8ecd5b8b88c8e89142f1b766"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6529/magpie-cli-linux-amd64"
      sha256 "9341222260bba9ad152142256724b8e0a7ce9708ad5d99e98e64f4dd8490811c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
