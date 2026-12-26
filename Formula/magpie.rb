class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7787/magpie-cli-darwin-arm64"
      sha256 "de2718954d56cf07f07b131529f4f948cdfb1b01bd6e72682dcbc8bdd83bbf8d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7787/magpie-cli-darwin-amd64"
      sha256 "5650af74ba92acebe9b34418a9e52a68e3c0c12a06430152b4cb562d16f8a6d6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7787/magpie-cli-linux-arm64"
      sha256 "24caed3cba635aa46a64f646090817995d0ad15a4eeb828de464be6982b4840b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7787/magpie-cli-linux-amd64"
      sha256 "efa483d5804a0cea01752c12e58ee29635238e6941617b01904ed7ebe15860dc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
