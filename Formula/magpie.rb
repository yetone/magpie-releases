class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5397/magpie-cli-darwin-arm64"
      sha256 "11683fb9cbe11117bb6ae81f4d68364d93ef170d7cca22bfe6058632992d411a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5397/magpie-cli-darwin-amd64"
      sha256 "8f941f97f155697933fb4fb4e8834d2a8c8c5ef9f3fedcdd8c9fc951aa34d885"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5397/magpie-cli-linux-arm64"
      sha256 "17ecf12ed2e2baa3344f8e1479d2c377971157f594d4fe1b0ab2b19c1b69156d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5397/magpie-cli-linux-amd64"
      sha256 "33e2e6468d9fff912feb9fb4fe44e60b2bf90d39ff11af9a2db1eab2ce3f1d43"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
