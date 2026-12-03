class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5549/magpie-cli-darwin-arm64"
      sha256 "79e22efe67b8aa694488d89926c0cf9934687c00f91b7af110e936f050c03f15"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5549/magpie-cli-darwin-amd64"
      sha256 "e67415b75274696eaf15ae4bf082dfa78d1337fc29fdef8ecd07b8f7f87596f1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5549/magpie-cli-linux-arm64"
      sha256 "e330f963c74a2053db5b2f8f30e9155f71fcee7e7c32db439f216c3816ffb6d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5549/magpie-cli-linux-amd64"
      sha256 "ba7ccc5c8083c4dd9a7a1643874ca464283d35e67aba7d003e36c1232de54c7a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
