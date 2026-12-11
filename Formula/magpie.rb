class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6188/magpie-cli-darwin-arm64"
      sha256 "34a8d35c4be43fe3b78fc4fb8edb223c1aca65083a0a1daa583987185b7137f3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6188/magpie-cli-darwin-amd64"
      sha256 "10d5a56ec346fd0f1f3d22d46ce5eba00fcbde51570b1c7e2d35b2d13fadf345"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6188/magpie-cli-linux-arm64"
      sha256 "645148dd786be86eca9d3a473583b5b5da02f654db4881282286ca4f56fae72b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6188/magpie-cli-linux-amd64"
      sha256 "446ec051d7409a33a0c1eaa71f612d1a22f97553f530c7ea2a7d8c86fbdf63cb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
