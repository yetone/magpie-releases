class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7857/magpie-cli-darwin-arm64"
      sha256 "e0a9c5aa0cbc9a5fe9ecd7dde7826b718ad543376b33226b44e53f2e94891f1c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7857/magpie-cli-darwin-amd64"
      sha256 "9eacc79598270db0fa46928458173d26c9fa548a28bc4cdc08496d232f126cbe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7857/magpie-cli-linux-arm64"
      sha256 "b7bb1b73bfd9fb944f24665c9988c45da610b46ccfc2d09357d924784f8efa34"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7857/magpie-cli-linux-amd64"
      sha256 "c3991dcbbd123e5d3a7ba12d7a4b04e7ffb651f95a57c1ce369786d7d5115ad1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
