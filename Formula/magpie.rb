class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7125/magpie-cli-darwin-arm64"
      sha256 "20a8877d1c74801ee934814a0bbcae7f00b253249b2071db5b0feb38a7d2f341"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7125/magpie-cli-darwin-amd64"
      sha256 "014da5c2ad6fa079c0339824dd7c7bf83e0a3aedbfeededed1770a025467a00a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7125/magpie-cli-linux-arm64"
      sha256 "6c125e197e692ca887673b8ebd61425b9e8aecb2e6b97636c8b87dd7d2e9f60b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7125/magpie-cli-linux-amd64"
      sha256 "26b1daad598ab7636d6937a310b0e35682eb75d0d1f94088e69c1181e7bd0be6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
