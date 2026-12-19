class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6758/magpie-cli-darwin-arm64"
      sha256 "39a127b4365d233bc43aab08ccea98053b82942f9165f1df797a58286f93f642"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6758/magpie-cli-darwin-amd64"
      sha256 "2c0276c70f77a80c069926ab7a899f3148c70f8ed13abb95ec6b2d150f46bf8f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6758/magpie-cli-linux-arm64"
      sha256 "e0d465ce550c8b0ab8176b446ea7452bfa929f9acffaae01346ffa8f3a11a3b2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6758/magpie-cli-linux-amd64"
      sha256 "aff4e56c52e57a94a9d2064ed76327662a82698f333de39073f831ceaa476d7e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
