class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6350/magpie-cli-darwin-arm64"
      sha256 "3772b142aaf8e7b85e3a37464b50498e744e692ac37a989b49bbf6057d9ddc75"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6350/magpie-cli-darwin-amd64"
      sha256 "4c13ce1c8f93be2eec42d9603c67f67577f850f1d84f908fef972593d823021c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6350/magpie-cli-linux-arm64"
      sha256 "5e14b91964913c26c9166465603a88675947d3b9452dc7caebfb1ccd84338a45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6350/magpie-cli-linux-amd64"
      sha256 "d959ee95e22c6424c292ef651d579d95cae30b242968c3e23a75b5dc0ee28a46"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
