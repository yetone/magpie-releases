class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7585/magpie-cli-darwin-arm64"
      sha256 "263cfa85c1b8bc07313bcc3e98d7c456e35f6e9275376c57b001b1c8f8ed9d99"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7585/magpie-cli-darwin-amd64"
      sha256 "95e45469bb11d7185cfc649bedbe99d1dc6dd16839640e0260ad2d6fec1225b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7585/magpie-cli-linux-arm64"
      sha256 "b95b49f318ad8fa53eae0a97b9608528a4cf25d1bb8478353c9534b8f28dbeaf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7585/magpie-cli-linux-amd64"
      sha256 "41ea1d94db9a208455908ce1d8dbe679bc5761472129e06ad069be107d629f0c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
