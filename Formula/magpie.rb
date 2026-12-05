class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5691/magpie-cli-darwin-arm64"
      sha256 "374df445c84c2aeaa14c847931aa87e37f3b725812a06d5c60fd05619cb48b55"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5691/magpie-cli-darwin-amd64"
      sha256 "d837c91637cd51fdee9efd61aca1818c9676f2772f80df4a99f2f04c1b0d12aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5691/magpie-cli-linux-arm64"
      sha256 "32aff30610cfe291999a042baf10a69cfaa3e7a12e3aee7e0b7e044cdb015368"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5691/magpie-cli-linux-amd64"
      sha256 "a3f445b264fe955da5e3e6253debd9389559514fbc3307306fd99fe06adc069d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
