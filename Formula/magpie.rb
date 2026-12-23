class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7165/magpie-cli-darwin-arm64"
      sha256 "fc70de8aa9b8f8a4c78e1a8b27377ec15d7b8f5bfe7bcfffab291cfd89a623aa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7165/magpie-cli-darwin-amd64"
      sha256 "0301729a586f4ff8a9161a9b743247fa3cfaea087c2ebeb799440bd85e8a502e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7165/magpie-cli-linux-arm64"
      sha256 "5f2b85051be32d30afbf2ec475f96aa4699cefb4945238a2814e29c2303cfa90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7165/magpie-cli-linux-amd64"
      sha256 "44bd2b30729250c9d6951eeb5156f1ebe3bb088dc9d2a971d7692e89be622b2a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
