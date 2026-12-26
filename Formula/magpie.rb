class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7772/magpie-cli-darwin-arm64"
      sha256 "8bcd5754f54a711f05265c41db49bfe021c219dcccd063e2a85b211ebc34278d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7772/magpie-cli-darwin-amd64"
      sha256 "545685e32c086c2ecae7193eff4960f863d9e099e9c1544fffadc84dbec62a78"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7772/magpie-cli-linux-arm64"
      sha256 "37f76864438a1c38f25e03518891300cfa4f60521c97197fb4d39a92411c5a31"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7772/magpie-cli-linux-amd64"
      sha256 "5d76313e21bf11a8b6d14a8b6fa5d58b285a71557259f941c78c6c625eca1962"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
