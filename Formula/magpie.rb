class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7364/magpie-cli-darwin-arm64"
      sha256 "a0bef8581239250c93ab78c39b5a92df0bd60a50365d0a3afe77479e8fe81090"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7364/magpie-cli-darwin-amd64"
      sha256 "59bc11564cb2d7b763719a6967d54163c5b86edc29f3c98b797b03c822374dc3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7364/magpie-cli-linux-arm64"
      sha256 "f748f8a23245a76644adef1ececa33e66f23679193595063f8e93d4b5838ede8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7364/magpie-cli-linux-amd64"
      sha256 "fcc034477375f04b68d3a92a67b52fb49668b8ae475a952f193686d7208ca27c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
