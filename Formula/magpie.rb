class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6971/magpie-cli-darwin-arm64"
      sha256 "997a000ee37f54b4c79757feda975af0e905b52eec3f5ccc9e70b144517c28e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6971/magpie-cli-darwin-amd64"
      sha256 "e3cfad6b5e9804420ec4bd0886b6974ed29bb28f3c862ece763a253a55476d9f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6971/magpie-cli-linux-arm64"
      sha256 "3ee85c3bc0984b002b1e247054b1b88daadd5a6c932acc7063ffc1ad4a39fdf0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6971/magpie-cli-linux-amd64"
      sha256 "91df7356ad88be50f2dc926bf4ccab74e7b7ede38cc0b29071338912572c737f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
