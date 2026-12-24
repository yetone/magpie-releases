class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7477/magpie-cli-darwin-arm64"
      sha256 "643bdb7cf96733c0cfe63c1e48eec82420c0ca5e626812d660232b5280d7a0c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7477/magpie-cli-darwin-amd64"
      sha256 "2ef903282dd4c0f79e8b9f1d3447405e23ee0eb2542f628bb4db64b46150445a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7477/magpie-cli-linux-arm64"
      sha256 "dd2b500e53b84e9f44330f3dfc491be2ac4fa3126ad1942d76c70c5a2bf55807"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7477/magpie-cli-linux-amd64"
      sha256 "4cb6126a402ca475f17278b5ec3524f43e9f931964ed0c26f4c649a36a7c14ab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
