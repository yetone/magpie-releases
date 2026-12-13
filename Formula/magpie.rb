class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6375/magpie-cli-darwin-arm64"
      sha256 "a8280004d3879f5fda0dd57fb9e7fe7b2ea7ab049dd5b1e758a8d7706aa9672f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6375/magpie-cli-darwin-amd64"
      sha256 "e1398be96f46ca65d514e7d70a530f1e26006345e092b8cc6fbb9986a8e2d577"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6375/magpie-cli-linux-arm64"
      sha256 "13456182f8a56618efa4ecaae0233345e7b50e4721bd3bdb784451beb747315c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6375/magpie-cli-linux-amd64"
      sha256 "9381dc8018ebeda46621ab3e010b79f00fe5791f4f9f0bcef92cd05a69a3b78f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
