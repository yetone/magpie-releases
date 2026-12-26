class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7779/magpie-cli-darwin-arm64"
      sha256 "c02f0cb8ff0fe6f066fb7d0882394d67a59c5f2e325fd08001d01062ff1a3857"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7779/magpie-cli-darwin-amd64"
      sha256 "c6d839263f6a16ecd0400c437c69b837b762020592229f03309a9d5a0b32688d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7779/magpie-cli-linux-arm64"
      sha256 "85e363f14d5d4420731252e053be28786a163c53621a79c13ca592b84ba49c3b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7779/magpie-cli-linux-amd64"
      sha256 "56720f4b725be6c4adf6d87b22a45e71fad0ae1f92f46574552ad766c8df3db5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
