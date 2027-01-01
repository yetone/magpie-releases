class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8233/magpie-cli-darwin-arm64"
      sha256 "f9484d23f80b0e7cbaebbcee8676e056906345f29de0e6bdec98dedd3436b814"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8233/magpie-cli-darwin-amd64"
      sha256 "e106dec151dc1a659e282e8b64a7a3a9d848e257429b39f369f2b22c9139d8db"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8233/magpie-cli-linux-arm64"
      sha256 "e4c3a9b6fde7928d2f97a79359ef14e734b499c7b79ff77278fa0f11cdb687bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8233/magpie-cli-linux-amd64"
      sha256 "a14968522c454a8a4ab87d3010da6a45a2c374b2d22eb2af99d242de7fbb2bee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
