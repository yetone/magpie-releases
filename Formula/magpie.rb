class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5525/magpie-cli-darwin-arm64"
      sha256 "e035efe3612c3c3a531b68a57f582b02bf1ab632b51319e6eb02b6b876c405cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5525/magpie-cli-darwin-amd64"
      sha256 "a90a3d7f3a37eb033c6c5eaa2ece14da3308c1eb94f16f938f8ca619164e5f57"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5525/magpie-cli-linux-arm64"
      sha256 "c2f09db79a497ff5a2d5a73a7f52a9be5f6736079d46cdf64cd395235ca10ed2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5525/magpie-cli-linux-amd64"
      sha256 "54d022caa49e3ad3e3b56cf3d4f86c760e83a8879b52216a951374b7011c8e87"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
