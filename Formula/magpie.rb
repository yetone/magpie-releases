class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6771/magpie-cli-darwin-arm64"
      sha256 "6a48c30fa9565b802f44404e455bb65ae06a6365934ec6c12e9bd08923bb91a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6771/magpie-cli-darwin-amd64"
      sha256 "dae61c0fed17c33ae42a69ea91be34c3d99c1b6a69e44aee7c18f0946dc2e7b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6771/magpie-cli-linux-arm64"
      sha256 "e3f11ffc7aa20a617e4a29ac09e0abbe43f07abb50e467a72404e8ef5d6cd439"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6771/magpie-cli-linux-amd64"
      sha256 "a84f0eb0b91be74af63f81ef9180aacb624e25076cadf57e9f4d766d6072659a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
