class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6897/magpie-cli-darwin-arm64"
      sha256 "e45bb5698cc9e8b411ce4b831f43b621bf9bb354cbe1bb291b10fe41f6967e1b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6897/magpie-cli-darwin-amd64"
      sha256 "9c1c166175fbad71f1f763141a6991b54636305193989f1e2e3b561a4ea05761"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6897/magpie-cli-linux-arm64"
      sha256 "9008c3811d75104c2067b832731f7a6b4943b55d78f7be1829aa6c5fcfbc3867"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6897/magpie-cli-linux-amd64"
      sha256 "4bdaff2fa420dc98ea050916f3ed4d1d8ba7019102d78b701cae5bfb370f11b2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
