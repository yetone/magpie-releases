class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7706/magpie-cli-darwin-arm64"
      sha256 "154494a1dcfc32919903f2db3a48fc48c5a6c8f7016542be8ab63fde167e5acf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7706/magpie-cli-darwin-amd64"
      sha256 "96cb432532dea60be2ba536099da73f05f53e28991f00bbbeee1c03189a3ff70"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7706/magpie-cli-linux-arm64"
      sha256 "d5b55213025455a34537765792d4251d7603c240891681e59edb044d0d8010d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7706/magpie-cli-linux-amd64"
      sha256 "69c8d989d5bd4a92a376062fca4105ab38bdb61b43a892e3f8f19e5d88eed264"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
