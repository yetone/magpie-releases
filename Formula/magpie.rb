class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7500/magpie-cli-darwin-arm64"
      sha256 "2bd842735f95beb766f7ed961fec15350ea20fb6c6fe53469794ac3bfb660f4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7500/magpie-cli-darwin-amd64"
      sha256 "b08598fa97f7828b08147a9c470f1760446f73ac24ddb191540533b64e501b31"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7500/magpie-cli-linux-arm64"
      sha256 "eac5c0e6f82d6fa251b22c277e944f239faa002f914d0f5b3a09912272e6ce6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7500/magpie-cli-linux-amd64"
      sha256 "39b8504757f499795fe5cc15f9e4beb72bf6f10d35022c25fff65b313a743248"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
