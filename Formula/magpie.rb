class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7294/magpie-cli-darwin-arm64"
      sha256 "75b6ee9fdc5fcbf21694982baba6f0beaac8a951d4f731013413a2dc8d1a597b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7294/magpie-cli-darwin-amd64"
      sha256 "e74114ce46c47c04d99b569aa9fd9e2a338d52ae8da1dc985c6a8f2e78cbd92f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7294/magpie-cli-linux-arm64"
      sha256 "ef4ee3609853d5bab76dad4b3c47e4ab08d34c48756fbc19f2ecf0d3d37b42ad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7294/magpie-cli-linux-amd64"
      sha256 "abc4db32cba83b0e43279f92bfd8f1712eed289f281ce37b9c2ff620b4032a5d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
