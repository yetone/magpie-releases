class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7845/magpie-cli-darwin-arm64"
      sha256 "d82886d4ec41d0f1797824a066a6b27d5f2136f66f0efc5a25414f7b9c0dc1f8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7845/magpie-cli-darwin-amd64"
      sha256 "cb3ce36716d678bbc4115fe44c95a560e416648124d3cd1d85006602fbd11a5a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7845/magpie-cli-linux-arm64"
      sha256 "0566b991989a68aaa8c5d9ead1e5532316427d44e7c4b723385b3671eb78df18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7845/magpie-cli-linux-amd64"
      sha256 "e5fdc60d11f029f504554f1f2b078b3003723b5edad8d7e808ae1a604cbbbec2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
