class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7632/magpie-cli-darwin-arm64"
      sha256 "55a7c49e733a561b3ca832d57b1b3cb24342bc2f4d87c8f5487c0fe064421e6d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7632/magpie-cli-darwin-amd64"
      sha256 "f2a07b3e3a30ce9c3a7ff5bbced9aefa4e68930101f462b659fcb736a111a9c4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7632/magpie-cli-linux-arm64"
      sha256 "d07746a1e5f2ba2582e1c25f1cdb9fb7fd006577af675bc35df4b95ef1cc416b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7632/magpie-cli-linux-amd64"
      sha256 "2acdc51def8b1c5c8087c7244e5a9d98ca9800fcab03212ce687e60d8891ab8c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
