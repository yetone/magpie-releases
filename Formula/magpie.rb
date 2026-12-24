class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7431/magpie-cli-darwin-arm64"
      sha256 "144b8970c20aca66b9606f9ee292e59b422e14fad4a5980b5aa4e5b13332bb2e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7431/magpie-cli-darwin-amd64"
      sha256 "9b32803292be46c61a3015940e31e5fbaeb61c8e1722371349773c254219b594"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7431/magpie-cli-linux-arm64"
      sha256 "f007ffedf519296472bda7a15b5da2cff7cae42f3ece62f302612112f7768b4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7431/magpie-cli-linux-amd64"
      sha256 "ccba68d4c909ea88778a0bfbeb63e78253107816c3e4cb6d0b5dd87500771dd4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
