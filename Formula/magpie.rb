class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6054/magpie-cli-darwin-arm64"
      sha256 "f27afca9fb3f9f4ac2c73032e812df8eced559eacafcf0e05017d192a8cc5bd4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6054/magpie-cli-darwin-amd64"
      sha256 "d46e6e337bcb31fec1a6a2314ccf06c019ab6141213d6f1a32630931d2c24dea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6054/magpie-cli-linux-arm64"
      sha256 "682d4ea8af40c896f8e6b9bc0598ab73b46706af6d0e7d3e015e94cdb2de6455"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6054/magpie-cli-linux-amd64"
      sha256 "c027818ba609b1a47a344df44e983849a88d0e86973a1c9e85fd53f2bce5e256"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
