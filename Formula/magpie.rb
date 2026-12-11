class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6186/magpie-cli-darwin-arm64"
      sha256 "7d5d97383bf6eb87b3559e545e2030e0cde18675ef2fa1a1c6e727d5ed3876a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6186/magpie-cli-darwin-amd64"
      sha256 "ee70e43bd1d337d3c0604da534e92dd32e55046271b5b22c353262fb609e61aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6186/magpie-cli-linux-arm64"
      sha256 "4a5c12749ea638c5a63935914cb7744c42983430834d3d2d833a3cfd30b307cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6186/magpie-cli-linux-amd64"
      sha256 "6b294e08f8f4dc358afd42cdb907c99f5f35e82affe3f207af751f8b9c9956f6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
