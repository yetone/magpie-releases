class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5206/magpie-cli-darwin-arm64"
      sha256 "4c14d68688d476579658f108d3ac40bcb53c2ec1f229a269ef7753c2988dfae3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5206/magpie-cli-darwin-amd64"
      sha256 "c4c9611d7ddb040dc9e08338f7d4e801db2aef3618402a2de42f9ee4e605da2f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5206/magpie-cli-linux-arm64"
      sha256 "b7cbbb5bfcad09b9bf68141fe2227404f40afca7e2ec7f7fbb022297ba9c3f91"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5206/magpie-cli-linux-amd64"
      sha256 "e715779390d5b4175d0c458c017758fc50b410658f2f7f2b1a9b92fa8f4386d7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
