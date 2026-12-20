class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6883/magpie-cli-darwin-arm64"
      sha256 "a7ccf60f1f884f4b558ac93883885034ce02a867380b1dedecb25b5882faee5c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6883/magpie-cli-darwin-amd64"
      sha256 "1ba9dca4bd77d5ad623d39daf9db49078c4e3bf78de59d708f859ed26c7a45b5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6883/magpie-cli-linux-arm64"
      sha256 "2ff612523b3c9c6dacc1051fcf22a891ee860e3a5f2ed304733fe946a8f525ac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6883/magpie-cli-linux-amd64"
      sha256 "28a14125407db2673d8121e2a79e0f8b2842007b586c4f1990bb2dee70fb96f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
