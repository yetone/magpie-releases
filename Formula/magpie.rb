class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5719/magpie-cli-darwin-arm64"
      sha256 "4de23f090c16f7d629ee695ee6a76aaac4c6860a40bb0c383b32154ed5f8a852"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5719/magpie-cli-darwin-amd64"
      sha256 "09cf29661637f1c411f245f30a52b4c6a32402d951406526266ea12c510e15c1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5719/magpie-cli-linux-arm64"
      sha256 "45c6946510580b2af09c64ee855e627b26468386c3d0d4bdd6e85fbe31aeccda"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5719/magpie-cli-linux-amd64"
      sha256 "6cf1a8bff5509b48f5c42f16c428928bd794a5fcc5667c1dab1adc12cfa81920"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
