class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6392/magpie-cli-darwin-arm64"
      sha256 "14dd9aee170d0c332a100fb4499ce7a2e0374bcfe3e34f73dc9ba9a39dca4861"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6392/magpie-cli-darwin-amd64"
      sha256 "30828e3771404acaedfaf2d0101b0af4f66b5f404dfc5575a1563007b2388da4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6392/magpie-cli-linux-arm64"
      sha256 "98e678de827d6dca7473e143c45e044d72c696f81431f761428d124044921978"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6392/magpie-cli-linux-amd64"
      sha256 "a3fda0f0646b15263a29d09a67ac016f66c3aff29b851e59cdb5bb2b5eb2e1f2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
