class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5830/magpie-cli-darwin-arm64"
      sha256 "497ed3a235e8b990b01e5bb2554c796ab5aa1bf33b5f4108b137d3def04176c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5830/magpie-cli-darwin-amd64"
      sha256 "ab0b10e6f2c301127f8fd3c8568933afe577e9d454295a7a0ffc94c46cfb8392"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5830/magpie-cli-linux-arm64"
      sha256 "5bd72793841590c0189ed35eea22e229dec06baca4d0be902455d578c22e524a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5830/magpie-cli-linux-amd64"
      sha256 "92891109ea744801eec21eb56912cce2ac4480873ac35e3538d8f795ecf1605d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
