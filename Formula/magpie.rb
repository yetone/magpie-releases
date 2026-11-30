class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5169/magpie-cli-darwin-arm64"
      sha256 "5cf5c5323f846f55e06c77d7bf903137e6b3e90377878c9e9c5ca942b07ed080"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5169/magpie-cli-darwin-amd64"
      sha256 "dd7f9adc42c1181c370492a840c9b802dc48fac1da8aceadeb79e2ccc50c9c25"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5169/magpie-cli-linux-arm64"
      sha256 "e2b125087381f6c64b02e1bda210c0759d7a25e6b5170cb231cec4b43fa24c0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5169/magpie-cli-linux-amd64"
      sha256 "109b4fd0d851e7c83e4538739ea915c10a94ebb26d5008565029d3284cf919ca"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
