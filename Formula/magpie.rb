class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6116/magpie-cli-darwin-arm64"
      sha256 "6ea20cbb73f2a622e390dbf96f3f26ca52d8341bbeddcdf1680925cd8d7807c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6116/magpie-cli-darwin-amd64"
      sha256 "c91d307ad40cd1b072cfc624fd0ccfc9c4f084174367ff13fdb7b269e10eea22"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6116/magpie-cli-linux-arm64"
      sha256 "8aeaa2609781fa6e54bcf9c0955bd2d1ecd7566a55016b4d57f9f410723df3aa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6116/magpie-cli-linux-amd64"
      sha256 "ddff0a97b44ab5e9c2827b7dcb78d28430e7eabf642ec1788ed395fa26debcb0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
