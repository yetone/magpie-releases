class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7286/magpie-cli-darwin-arm64"
      sha256 "d289c1f09f80fd8ded4141b802dbe9aa5e9a858b9e7db388dc712ae4c2758c1c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7286/magpie-cli-darwin-amd64"
      sha256 "9c9c9794c24015a0dde0adfac6726b988b9ef5f4d5bf570b4f200f15a51be18b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7286/magpie-cli-linux-arm64"
      sha256 "8ca0483f5dd4cd7426312222f8a730f153110f8e4c860eeb340fc830d3cefd2b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7286/magpie-cli-linux-amd64"
      sha256 "76efc2c0320a3e5b3a5f7a7b1233f0347d2fb9e99f42343fc67f669707d12a6f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
