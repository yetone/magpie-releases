class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6283/magpie-cli-darwin-arm64"
      sha256 "17ab0d4b39839ed08d6b54cf8c86e74cc8bad9af55a04fd00f7538fd0d48ce43"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6283/magpie-cli-darwin-amd64"
      sha256 "3c08b07dd92575509562f2ef0cdf72bebedcdc23e2a70ff9c21080a29d397725"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6283/magpie-cli-linux-arm64"
      sha256 "0744ff4eee87caf9b546adc99fd424182fe30b32566ebbdf3f0cfa72f4d23d6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6283/magpie-cli-linux-amd64"
      sha256 "1f2607a5c86635cbcb66c7d505e7d33cab32709dee33c507750c0ce6891e6a7d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
