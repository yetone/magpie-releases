class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5515/magpie-cli-darwin-arm64"
      sha256 "96e7e2e5286fac5662ce2371b821fb6274ac8327fd57fb847c6426cc2a2bc809"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5515/magpie-cli-darwin-amd64"
      sha256 "d788e8398079d8f89b45832a897d5363624992ed1025c90b4f11915ccfa4634b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5515/magpie-cli-linux-arm64"
      sha256 "d08fff0cf8fa54adc8211e581b963d54975d1a917c310d542ce1b60aeeba7e61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5515/magpie-cli-linux-amd64"
      sha256 "18f852beae62ec0d56bf4103cbe6b1aaf1250868cb5464a9a4663da875f5e6ff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
