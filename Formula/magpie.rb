class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6410/magpie-cli-darwin-arm64"
      sha256 "68cba33dc528fbf7ace3ca0e04d5fbb9faf1f4c23448400b6731b482c218ce0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6410/magpie-cli-darwin-amd64"
      sha256 "3280b86e279af77bb994f09e1cfbe5ae8f75b473b19d51bf22feaad24cd4b6a0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6410/magpie-cli-linux-arm64"
      sha256 "cafe3314c7a18f4ae9b49c32a1278d0f42b778ed5bda160008f8e882de9a0af4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6410/magpie-cli-linux-amd64"
      sha256 "0623992426b7e3f9455130cfdd9fed042442624d826eae5f4ecf782d56d9b420"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
