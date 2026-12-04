class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5637/magpie-cli-darwin-arm64"
      sha256 "77f0ae21b62f8ae31fa4413f5fd38f1a907efbd506aee8d3630c82c4af7bc330"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5637/magpie-cli-darwin-amd64"
      sha256 "176bd4ef1d53726444833a73851ab89c681fc4570889339fa2b791d9faaac684"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5637/magpie-cli-linux-arm64"
      sha256 "b540745fa68cd76dfacb87aaadea43a417988b3ac19d075f956a692c359cb82a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5637/magpie-cli-linux-amd64"
      sha256 "38a45f863681161e439ca7f678a6fe7e95ac5d58cbdf7eeef0c69318bedcccab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
