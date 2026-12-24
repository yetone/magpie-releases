class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7451/magpie-cli-darwin-arm64"
      sha256 "af73fa551c954958a1064392bbdf1b651646df1f31590ba42858ed6b74d8feba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7451/magpie-cli-darwin-amd64"
      sha256 "61cc9453d06f5642e6e55fcb20ae89f8365a8ceafe00e8c8bdb1aff12437098c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7451/magpie-cli-linux-arm64"
      sha256 "651132b9a33b99cac366aa8e93cee2af108bbf23e293de6b92a42b4537912d5f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7451/magpie-cli-linux-amd64"
      sha256 "2313a926d86f3ea016e8bf567969cfecbde27307562a12ff50b93392f6e0c6f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
