class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7369/magpie-cli-darwin-arm64"
      sha256 "3ccd186c9ed6f01d86fb5ba9bc3a6ac8e7d734dc3875b2e46f296355872e723f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7369/magpie-cli-darwin-amd64"
      sha256 "2952a462bca07b5b9bd3fdb46e879526e8dee942a9f5a0298855ce0dd1385aab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7369/magpie-cli-linux-arm64"
      sha256 "0c120f74ce6cdca7794cb3a5bb64ae1a536a441968ef0acd4cfc52e48e096f21"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7369/magpie-cli-linux-amd64"
      sha256 "55c0eeae48af778ceac45292e23c5107866d73a458c5eefa8570f11612e2a0c0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
