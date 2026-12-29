class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7949/magpie-cli-darwin-arm64"
      sha256 "6a07b9fa5b66f9ba3d89691d1cf9264f4ff346fa68b54fb2b839f345e171defa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7949/magpie-cli-darwin-amd64"
      sha256 "7aac3041065310d6777178c93cb443c4e1c356fb49e44b855800b57372265c15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7949/magpie-cli-linux-arm64"
      sha256 "fc622a6dee9276562a4a8004ea911cdf185e0610706469c3fbdeb7c983c65f5a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7949/magpie-cli-linux-amd64"
      sha256 "879946d9965caf88d8dda49191b37cdc4dbf1ecfa71a3fbf44b6d945d9c7fa95"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
