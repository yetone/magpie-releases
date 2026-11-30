class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5183/magpie-cli-darwin-arm64"
      sha256 "c9f52ea427c56be65c6b2f1c809e185eaec7ea3bf6bbed21b813cddf8dc6c611"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5183/magpie-cli-darwin-amd64"
      sha256 "5a676c8c78804461ab9ffe3fed0eece721695f01e1d9c5634ae2e438dd6ae5ea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5183/magpie-cli-linux-arm64"
      sha256 "2e04e88d183505d12c3b2a876ebf5d6cc28cf868d21d110519429247773a58c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5183/magpie-cli-linux-amd64"
      sha256 "77eb3b3cab3eb562f7e78c2edf58df9edc4d711bca799c200c086e1ee1f79782"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
