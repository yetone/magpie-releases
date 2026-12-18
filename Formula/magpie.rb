class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6709/magpie-cli-darwin-arm64"
      sha256 "b8c7a5c537b70aef51bc2203028e4cbd134ceed94439d89910ae091a93fe76ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6709/magpie-cli-darwin-amd64"
      sha256 "94131c3747c112865f470c4c815a17c3de2e1b37cbc4af679c7f5c2786aa31c3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6709/magpie-cli-linux-arm64"
      sha256 "6ec760e2e65d4da398fa5e7556c6fc46894115431506ecc96159b31cb2dc6f34"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6709/magpie-cli-linux-amd64"
      sha256 "ed3c6672c6d0e76baef717151abf67da739dc15f8af3801c9d98c8e0f3332207"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
