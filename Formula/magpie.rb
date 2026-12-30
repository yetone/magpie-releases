class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8065/magpie-cli-darwin-arm64"
      sha256 "f46c2f766cbea7eb91acc6d99c400ad4a110a321b24ba6cb13eedb6ad9215270"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8065/magpie-cli-darwin-amd64"
      sha256 "5fa23c854e93dc41a93b2e9be36a42104d0b03d9cf540f737fb2a78a330a0f7f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8065/magpie-cli-linux-arm64"
      sha256 "cd7d448547c69970e270a62ea458fce6758ec7cb2b7d58a2fd75802cec68e123"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8065/magpie-cli-linux-amd64"
      sha256 "6d059436bb29b913b7f029ff4962bb2bb0e0a9187d17e205f0f10da234b88e35"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
