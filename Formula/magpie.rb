class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6653/magpie-cli-darwin-arm64"
      sha256 "2c914aca8c08a494e90e6b83ffc9b969d61ac64fa1ff135168fa3c03f95274c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6653/magpie-cli-darwin-amd64"
      sha256 "791d6089fc688c9d534bb818b826d182a2b1c53e2af26081d07702cf38001ba9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6653/magpie-cli-linux-arm64"
      sha256 "99c9d07b67224cfa4d265d68df99a8e680c6744e03e9e499f7c88cbd5ac4712e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6653/magpie-cli-linux-amd64"
      sha256 "0fa66b371c677190ed20763c26ca70295dab78c6b9225c414bce84f20ba74ec7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
