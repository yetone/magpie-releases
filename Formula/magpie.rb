class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8184/magpie-cli-darwin-arm64"
      sha256 "79b82ae5309dcc8d1f1d1c6430f1fa184e544ea77de1221241f076a7c077376b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8184/magpie-cli-darwin-amd64"
      sha256 "09cf873cd89fa8c03aacf4bdd5b4a1b078c7fc3f613bfc38b6c3e04953b2e18e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8184/magpie-cli-linux-arm64"
      sha256 "e146b2c229afa501db44ac974b0af3c3e04b36863aafa372a647c4a87bc8609f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8184/magpie-cli-linux-amd64"
      sha256 "d976f4fef06c6a5c08861d069b146fa067ef905a14c1bbf66b88506817e0655b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
