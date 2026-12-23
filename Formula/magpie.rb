class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7133/magpie-cli-darwin-arm64"
      sha256 "1ec95e3e6a15a5d464ea27bca204dac70b73eb696033cf83233efc8b69f559ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7133/magpie-cli-darwin-amd64"
      sha256 "0010cbb825d3e96e47c78eb6afcb75f4a07df1b06e53029f89f9a34fa733640b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7133/magpie-cli-linux-arm64"
      sha256 "f8c17f979db92144df365b4229de3a92d9fabfa69d18034fcc8eb63fcb4b9e2b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7133/magpie-cli-linux-amd64"
      sha256 "a27edcfc2221b8cc22ee78f9ba5f15bcd94cc40510d201aea63b8c345feeab7a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
