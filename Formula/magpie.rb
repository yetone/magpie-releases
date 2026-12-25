class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7550/magpie-cli-darwin-arm64"
      sha256 "4e9d6b6a9efa7073eacf39bff19d9a316f738cfa468a5e58287ec000ea118901"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7550/magpie-cli-darwin-amd64"
      sha256 "1da3152140532755fb361b1580b0699f7fa6eec370694811cad081e57bcd4312"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7550/magpie-cli-linux-arm64"
      sha256 "feb04c4676bdae2ca964c386f5abbfd38adb2b53138fd1e5e72c580c9d2e2eb5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7550/magpie-cli-linux-amd64"
      sha256 "5b00f6771373b560efec0a879b59a4c941b2e616746496bc21557432cbff852a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
