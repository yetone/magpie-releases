class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7849/magpie-cli-darwin-arm64"
      sha256 "c0793ebb1ce1b2184e75491f773f6895e21c44b5d938f101245ee0b9e3089f86"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7849/magpie-cli-darwin-amd64"
      sha256 "e979a2a59bc28b5c978e0f2bef6ac08ad0535576c0a28dd1b204ae4cae0ebd40"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7849/magpie-cli-linux-arm64"
      sha256 "83be946b288e5fac9967213c7218e6452819c40f8648fbf86633ec15c0022980"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7849/magpie-cli-linux-amd64"
      sha256 "4c234c8f9d98a4d1ed87e2f76de7fcc44c6880a49526aea98ec08ab5855b3e18"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
