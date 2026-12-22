class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7116/magpie-cli-darwin-arm64"
      sha256 "2934e30426e94266d4d8c8e661a20d25d0670bfc3ec71fabf363cfede304737f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7116/magpie-cli-darwin-amd64"
      sha256 "ee6f4789e7d7e69deeac214818833cb5c62faed1eb1248f98b2eca73873170c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7116/magpie-cli-linux-arm64"
      sha256 "69fac9435fd1e918a35f2ada62af0f7d95d46718ccd5c35fbddd54333f611bb4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7116/magpie-cli-linux-amd64"
      sha256 "4a1849effb364cfe134fab6bcb8a303b5afd7137da5e08f7f95fe444523f010c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
