class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7853/magpie-cli-darwin-arm64"
      sha256 "cc3a210a3876ae023402a43fbbee15b783d50059e2930fc88936cdebb3409418"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7853/magpie-cli-darwin-amd64"
      sha256 "360f9719c2fb6df25ec522ce4ff0cae512dd4f9c47db300fb96cdf8c54120d7d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7853/magpie-cli-linux-arm64"
      sha256 "c7b234c94605c545c7e8fc45a68072e5a2cfd664bfaadecf073c6d84b3898bbc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7853/magpie-cli-linux-amd64"
      sha256 "a34fe42a8b4549cb9b967e2f82dd1e0e95a5c4cbc4dbf5b618350c18bdd56eb4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
