class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6953/magpie-cli-darwin-arm64"
      sha256 "8efac7ec0665b0a223be6e2f342083090ae25749c9c0bdf4fb8dfffdc7d0dc32"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6953/magpie-cli-darwin-amd64"
      sha256 "1bfa8d6c08ad723d5da94584a14ef5521e6391cf3fd72b1e1f3bab1093cc8217"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6953/magpie-cli-linux-arm64"
      sha256 "68ecdb1070b05b3dd46a5230ca710533fc73a9bc3cb4bda11b7bec734db052db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6953/magpie-cli-linux-amd64"
      sha256 "66c21d96e7a7c5010105627c2f12eb1c81e28365e9a43d14198addcb7850ef29"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
