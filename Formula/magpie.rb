class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5234/magpie-cli-darwin-arm64"
      sha256 "590b8c4a18509cb2197021a350c8e39542ee436bc420b96d0853297f10fb8b4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5234/magpie-cli-darwin-amd64"
      sha256 "bf7aa2ec450f7f6e61b1300ea4c73311231856c359d70b483886e9ad1462b450"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5234/magpie-cli-linux-arm64"
      sha256 "63975ec4e4d0bf82cffddbbc9e47218be50aa453819042ef4277eac961a673c0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5234/magpie-cli-linux-amd64"
      sha256 "df4e9486eb89fae13a2d46121af7a334bd16d0d0128924753d647bc04cc7ff6d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
