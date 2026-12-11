class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6256/magpie-cli-darwin-arm64"
      sha256 "2c38e39569f4ae360679d38269fa129c465ae980113c265d074620201a226e55"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6256/magpie-cli-darwin-amd64"
      sha256 "7d23ed41b1b8275a5522a638043c48442fef1c14c6f93f502217735ffd2b0281"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6256/magpie-cli-linux-arm64"
      sha256 "dcac6dca9d02b325da0bc9b33e047d17845c91d81c738f7b8d254fa2211aae06"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6256/magpie-cli-linux-amd64"
      sha256 "166ec85f82fe4a39fb502f5ae1b2ce121a8969fdc291940a615c9bf7e2211945"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
