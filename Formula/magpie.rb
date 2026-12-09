class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6061/magpie-cli-darwin-arm64"
      sha256 "0c8e4763f5e01dc32ca1f225c19c49c000802000b1e6a92bbf8812eda6033872"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6061/magpie-cli-darwin-amd64"
      sha256 "8d92aae3693a24ffee5ff682d93ac14d21a35ad283c4a385d5ceb8ff0c68a6cc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6061/magpie-cli-linux-arm64"
      sha256 "00797272de0043bd4e065a56e2ab395e8418553291f752ee2c7f6aac2b7beaa3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6061/magpie-cli-linux-amd64"
      sha256 "f484d0c9c3b0d40c8c7177ef59341e7a42e23217be58701a5cf1d459c5bcc477"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
