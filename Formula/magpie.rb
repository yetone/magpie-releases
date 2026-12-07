class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5897/magpie-cli-darwin-arm64"
      sha256 "897020cbfb13b8eff55de890e275a97e45bc553167f8a6045fcb20d59caf9dea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5897/magpie-cli-darwin-amd64"
      sha256 "99bd80248dea541873e28aca5e3767df9b4b76fd144ecf958c7e7cc8fe36b4a0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5897/magpie-cli-linux-arm64"
      sha256 "22061acf53643c56424e4a72885b7d16101f4629cc8e069924966c67435ff0a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5897/magpie-cli-linux-amd64"
      sha256 "5a4e286c571113cef2a2b70ea61ac96ab98c2de48a0bf8a4d6a89452a8946503"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
