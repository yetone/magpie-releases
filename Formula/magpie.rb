class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7206/magpie-cli-darwin-arm64"
      sha256 "ac5d48a0f44fe3f8a3d20abfb01b0e114c288e3097c266f79cce1d45941fcf42"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7206/magpie-cli-darwin-amd64"
      sha256 "476a57ce55545ac6eb55cf7b774398612ce9a17950ebfa4eec0d14e15de07b37"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7206/magpie-cli-linux-arm64"
      sha256 "8f359915e87bd59273f313cb7f0da6e0917c7943a2cc6060893b82259ec165ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7206/magpie-cli-linux-amd64"
      sha256 "a9734b4273befff4dcf4021a378efe50b13e45b91183a76001fec61766c04841"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
