class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7528/magpie-cli-darwin-arm64"
      sha256 "223f62818f2c194de792be363a73dcca981227056c033c8c189d1afaacfd3050"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7528/magpie-cli-darwin-amd64"
      sha256 "ad43d8a8e31fd6ff4a084209c73f9210c60dd42dbc9b16d095dc84cdd43246db"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7528/magpie-cli-linux-arm64"
      sha256 "b9bfde1af278d657499d98b1c373d3e9483d1ca3eae061fc7f24d429f2a5209b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7528/magpie-cli-linux-amd64"
      sha256 "d85af1cd692fec982681a18bb2af15abac5a51243f191b0f4b121339f72ff5ac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
