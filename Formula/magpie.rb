class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7386/magpie-cli-darwin-arm64"
      sha256 "e0bf01139219de97d0a2663c1b137989395e4939e98c24e6a37e8550a980089f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7386/magpie-cli-darwin-amd64"
      sha256 "a0350f473e15f80d656c509e94214b4e8bda82c76ff3b4263ed1c67291d07d0f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7386/magpie-cli-linux-arm64"
      sha256 "882f7b9e07142e692844cfd52f6669ce8ee90bc0fb762ce7e706f188365b2b9b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7386/magpie-cli-linux-amd64"
      sha256 "c6bd66f2edd6098e8654146bcc5f907ca735f05f512b64f8b5923f92b583d140"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
