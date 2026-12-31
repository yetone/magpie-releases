class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8124/magpie-cli-darwin-arm64"
      sha256 "713099efd3b24319107a6f25beba7e6110203a74c2cb03395d19650796dc4545"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8124/magpie-cli-darwin-amd64"
      sha256 "c4d4dac6cf78441cda8bf9e2a5b642f619216a3656856ed29ea12d37af5ae4b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8124/magpie-cli-linux-arm64"
      sha256 "a5e9d764517ed0dbe06b0f49485bda4493058cd9c63fe1296a464f05d8884dda"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8124/magpie-cli-linux-amd64"
      sha256 "ddb778f67fff665ad4e103ddb087e48265d0cc244c464da420c3229e0d315f65"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
