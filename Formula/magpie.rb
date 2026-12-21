class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7001/magpie-cli-darwin-arm64"
      sha256 "11e4dbe484d6de4291ca172c414c5a32d71fc88b3f208e46d962c93715cce39c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7001/magpie-cli-darwin-amd64"
      sha256 "f90d07b24436bf69072d32593f6614bd8c52b05b222c8a2cb80c8ff101e767f3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7001/magpie-cli-linux-arm64"
      sha256 "40c8115873a44f9c042edb42eaaf68b3d0f2a77760e4f9f65b3ba6ded5d67743"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7001/magpie-cli-linux-amd64"
      sha256 "f21a294b642dc8f4b5e3be6a929aaaa67c0a73ae11d92a916e345ee96634cc96"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
