class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8007/magpie-cli-darwin-arm64"
      sha256 "b8407bc54debcce6894cd7fd997fe48d6aa9c4e60141f88f5c9fbd855d125702"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8007/magpie-cli-darwin-amd64"
      sha256 "e780369ef624ecfd2986703b26b419f3520751eb60c9cffe53db1cbd94ce729c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8007/magpie-cli-linux-arm64"
      sha256 "cac92e379487d2b12227fb6364697f8038e5cd184c5c802a66486f71b86f313a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8007/magpie-cli-linux-amd64"
      sha256 "a470130794833d82add8d5e554098cb1d69ace1d072a3ed8b7f3c060a525ae06"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
