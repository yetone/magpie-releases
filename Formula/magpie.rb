class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8240/magpie-cli-darwin-arm64"
      sha256 "60cc81d04190eed689073eb21967ba4ad0940490fe409a685bfb236e152d5f87"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8240/magpie-cli-darwin-amd64"
      sha256 "6ca7f98a12b3338d3c94b4b0303f6659bc38763e0ff3cbc4068f97d56b3cae86"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8240/magpie-cli-linux-arm64"
      sha256 "7f2813d5f660000eb0f856543a18a4896860f4d5442b072d49c6595fd2ea8a39"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8240/magpie-cli-linux-amd64"
      sha256 "1a919de8513ffb4adb0b0bf177a919841384ed2b85a1380c17b8042d713639f4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
