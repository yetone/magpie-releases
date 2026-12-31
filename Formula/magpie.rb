class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8151/magpie-cli-darwin-arm64"
      sha256 "dd8d5750d7b7eb385a37d652ea95f74870e8a92c39bf11f9825920d6f0d108aa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8151/magpie-cli-darwin-amd64"
      sha256 "c503f49d467380e922ca45b2b1d096bff2ce506788cba95ce1b9710c92da0148"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8151/magpie-cli-linux-arm64"
      sha256 "e2b74883e2ad6434038e995f345c3a2a29cd48afb61f4eca1beb84e292924384"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8151/magpie-cli-linux-amd64"
      sha256 "4712c0ed01828c49e523f416728c47187852148edcbd520598010c79ecc3ba75"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
