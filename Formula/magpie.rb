class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6387/magpie-cli-darwin-arm64"
      sha256 "933b91206588714d9117a26688669a9c754b5e9d80a36bf0e98a8c9aa9a23009"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6387/magpie-cli-darwin-amd64"
      sha256 "42f9610648ec6224ec38a4a3ed7d1bf78da59574677a588d4335cf8633f4dc01"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6387/magpie-cli-linux-arm64"
      sha256 "c3e6a2d98c1f247b25983cf8015f523933c02ad488da78d58192060e4e866208"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6387/magpie-cli-linux-amd64"
      sha256 "996a0f38e28c63333eb7c4c7d2e79ce913b7143acb57f0492279ed45d9f2658b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
