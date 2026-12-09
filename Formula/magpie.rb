class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6039/magpie-cli-darwin-arm64"
      sha256 "17a94865c1fe8ef1510e527748baddfd9f102f7f4d459747c95628aebac69a3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6039/magpie-cli-darwin-amd64"
      sha256 "26c6c4894e78f5bd6bfbd008e09cce24ebb6785841f23541edc6b564b5292262"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6039/magpie-cli-linux-arm64"
      sha256 "6f99965af5d7ec42ea9dc52e0b93b5b806b87d806bedc4862cd07968be451e18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6039/magpie-cli-linux-amd64"
      sha256 "60bf2da6483dd7f2221d23ed156ad6b40c787de6b1fdb7d5432b36fc65ffe52e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
