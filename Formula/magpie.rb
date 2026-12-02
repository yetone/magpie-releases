class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5423/magpie-cli-darwin-arm64"
      sha256 "9441bf1ff4fc90b2581127909535e33f7553ba06591f86ce71337c0d89100038"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5423/magpie-cli-darwin-amd64"
      sha256 "1d9e763c611664990cc05d46e5c60e53d95e18a4e2a849a50918d46d4274c781"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5423/magpie-cli-linux-arm64"
      sha256 "34eaac619451720ba0db92c718386a6321aabd3ee6e8fe08513009d86ac9aaf4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5423/magpie-cli-linux-amd64"
      sha256 "e9596a103f8eb98bff688a1827fca69857ed31bc4c274b26174fb8f8dbd5d3f3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
