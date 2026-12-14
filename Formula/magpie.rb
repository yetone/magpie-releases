class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6460/magpie-cli-darwin-arm64"
      sha256 "44869e2c5a4481f50949f7eac6ac49cfca701d484f303c9f47769349b787c2e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6460/magpie-cli-darwin-amd64"
      sha256 "093d26fd3e193db46ddeb31d25e51bd50c7bbaad8ae2c1aa57457ee120a5c5c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6460/magpie-cli-linux-arm64"
      sha256 "25e11222b4e13b9a3b956162056ffa1a1dd8e2d4f7e1a21e9f43bced36c2f403"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6460/magpie-cli-linux-amd64"
      sha256 "86c9f527de068f397db1ade20d029ce64a5b047d259b1df1709e44da0bf64bd1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
