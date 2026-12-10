class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6122/magpie-cli-darwin-arm64"
      sha256 "db3003852688f47cb6d5ba17be534bb340a6597964b7e5d59b962ea68df6cfc8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6122/magpie-cli-darwin-amd64"
      sha256 "5ee31c7d7fe343276a13540f43ddb766ee29695069e249f37e376bd2b3beac99"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6122/magpie-cli-linux-arm64"
      sha256 "54a1335ecc32676668a20c062d7cb5a47cec21f18f67e8995683a06039dc921a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6122/magpie-cli-linux-amd64"
      sha256 "35d59fd084e7221a79ffb9e295e6662ed9fbd7c9ff63d47b4ec6c2bf269426fb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
