class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7042/magpie-cli-darwin-arm64"
      sha256 "521b52a921af043535179706e18e7948761d855a56e2d2bed8c2491a2bc41fbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7042/magpie-cli-darwin-amd64"
      sha256 "edc04d793ba001e7559e1a18e44f8f3bdb22e9f795a2b17bc23cdd043d1afd8e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7042/magpie-cli-linux-arm64"
      sha256 "5db26eccb4425484d88f9f909147e8493383f4bce11055919d8705733e8ed411"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7042/magpie-cli-linux-amd64"
      sha256 "28a9669f5f30f810537a4ed44d955d4249f63a786fba15d2af8b7a7668147cb5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
