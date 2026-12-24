class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7401/magpie-cli-darwin-arm64"
      sha256 "57ddbb1ccdae1a3e8555fd4fef655e5ed484e42775910bc2b22fba79784d245b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7401/magpie-cli-darwin-amd64"
      sha256 "6aeabbab5e0bc3f3caa8a609dbc792ad51fdc767ee1198a2141ac842cdaa848f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7401/magpie-cli-linux-arm64"
      sha256 "53d998f3523e70ac7ccf578b5fd85db6f6bef0178eaa225970aa43623298a62b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7401/magpie-cli-linux-amd64"
      sha256 "e81b67d32df702c891d87eb0c44e9a4ff7985ae6115dad4b51092a2356283b4e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
