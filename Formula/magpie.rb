class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7101/magpie-cli-darwin-arm64"
      sha256 "894b06c59c95ca0f7bd9a1f0e6b9593256fc31f832d24ed17721f3caf50dc78d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7101/magpie-cli-darwin-amd64"
      sha256 "f9c450ef13115a205eb62eb66ecb52e6bd04db1e10a0fae6a92429b15d5d76e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7101/magpie-cli-linux-arm64"
      sha256 "a5ffe61c82dd9af7bc1bf3853d4b4e4f6809ba15aa972b0e481d2c5a0137ac11"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7101/magpie-cli-linux-amd64"
      sha256 "e077fe0db89c1a5e84b58262bcb48964af9f1d13a218a4adf0fac7c1de1a7fdb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
