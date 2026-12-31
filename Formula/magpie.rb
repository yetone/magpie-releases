class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8149/magpie-cli-darwin-arm64"
      sha256 "41eae81fbe2679cc57ce3986f6aa02b139d5d829a186f2a12ae844bc8ced437a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8149/magpie-cli-darwin-amd64"
      sha256 "ef75bd2350582dc49601490931baa93c7cba61b19363a7254efe1b2912cdac16"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8149/magpie-cli-linux-arm64"
      sha256 "581f59cd21c5d25591be4f0a22d645a5ba8964aa4ca572971cb502c82c838adc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8149/magpie-cli-linux-amd64"
      sha256 "da633877746a54c4a9a538c4843299cbb385ec7d6b1a29b717f5b8a7758aca0b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
