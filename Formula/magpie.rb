class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8025/magpie-cli-darwin-arm64"
      sha256 "14164c1e061e1f40ad97410e70f32c768cd1ea055e6d33afaef65f8e5c9f27b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8025/magpie-cli-darwin-amd64"
      sha256 "4ae449c7266f24816b923c39b45b33f3b2455779aab763902632db97ada4376e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8025/magpie-cli-linux-arm64"
      sha256 "ad055484ace776d477f28731dfabf9cf6c01e0e222ca5a344802315b7a79e38f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8025/magpie-cli-linux-amd64"
      sha256 "0c340aff523cd97acd5cad94f12caa1520a65bfdd80d08e2a5b69b5f6c778416"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
