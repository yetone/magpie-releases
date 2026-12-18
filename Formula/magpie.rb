class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6681/magpie-cli-darwin-arm64"
      sha256 "0d913efe0dc0a7baea22d7a67eb54b1ee93af4d5d66a8b6f5373808fd93a5c2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6681/magpie-cli-darwin-amd64"
      sha256 "5c96782ceced0d70501893b400240aa294a843d8a4754fa144dbc302b33d4065"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6681/magpie-cli-linux-arm64"
      sha256 "12db63ba4ba6d7898d8840e60b8403147181f0e83564987f8f53fa1981dddb75"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6681/magpie-cli-linux-amd64"
      sha256 "d05c93d3cff592746d530488c6ee8dcc69c24d89b032f542adfa453821db9013"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
