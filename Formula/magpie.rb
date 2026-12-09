class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5994/magpie-cli-darwin-arm64"
      sha256 "a5951c8efd9161d4e2273271c02defe631243bc618823698f541b572ae171beb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5994/magpie-cli-darwin-amd64"
      sha256 "a2c6de7678cc8232c72de70d42ae2f9cafcb1d362855384a3d04f99e41f74b17"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5994/magpie-cli-linux-arm64"
      sha256 "8eb58146c5731ef1f1a992e455254bba553af2649475b47ced4d4c387b4e7c55"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5994/magpie-cli-linux-amd64"
      sha256 "6331da647c098ab736dcaed2593b527df32e894092e8ec90aa0a2f83272822ec"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
