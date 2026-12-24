class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7319/magpie-cli-darwin-arm64"
      sha256 "68de4895fffbe8b13b1e2180fe95d8055dcb814b8127ece3c698e39803c48860"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7319/magpie-cli-darwin-amd64"
      sha256 "56ade8c3f887598bffca70ab51c2ee7503c455813f850541a9f70df15ac99415"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7319/magpie-cli-linux-arm64"
      sha256 "4d50fd94320f10399c67dcd42d441d8d97f9ca7180d2a2fb27dc447d29f1f6db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7319/magpie-cli-linux-amd64"
      sha256 "c314abf7eca9ded28ec6f45cd5d91981379027a5114c6d8eb2f0e58b60d60f57"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
