class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5496/magpie-cli-darwin-arm64"
      sha256 "9010cbbc0d361a1d8c009001451462c264929e36e5c15fbe3777206517f941a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5496/magpie-cli-darwin-amd64"
      sha256 "4c5c1655d162514cea568d1ad9fe0c81ee226a5331c2bebe8a7b09723a0fd49a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5496/magpie-cli-linux-arm64"
      sha256 "fc748411a26d4b0492c60e6355f7bb9861cbb62f0efe2368491b1e0d4d7b650c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5496/magpie-cli-linux-amd64"
      sha256 "e43abf18e84be55c1ac92100358c83a85ce3eda029cb88a059817fd950de7e5e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
