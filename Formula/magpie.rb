class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7996/magpie-cli-darwin-arm64"
      sha256 "b4b950a8afc0b82072bd163529e16ecf5152766ecf98a0febb225dac09b9c4bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7996/magpie-cli-darwin-amd64"
      sha256 "6811a299e7edd5b69a1c78591eb56149cc892573e298eb9e2bc148b2fc3be8aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7996/magpie-cli-linux-arm64"
      sha256 "867d9541a31720a845df2dcf79fd9e8fd9a399b2369ba62081063491b9a9e57a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7996/magpie-cli-linux-amd64"
      sha256 "08a8e49989c6285b0948e48d51c6e6d7baa7a7f470124a54835be3f3f27c63b3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
