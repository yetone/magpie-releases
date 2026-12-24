class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7457/magpie-cli-darwin-arm64"
      sha256 "158d97d1eb7d03cde270804d2bee9994a73c4bdd5a328af116436b8bdb0f22c8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7457/magpie-cli-darwin-amd64"
      sha256 "cda2973e25a88f7ff61ec76bc4a9d1d5d44a61d5d22c70f2e66223a4970c18e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7457/magpie-cli-linux-arm64"
      sha256 "ff458ea03dbfc083addc21d889b47710540931ee4542817e2eb30aabccd38b2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7457/magpie-cli-linux-amd64"
      sha256 "5731e1673bc9d726b660d45902575bc1e676ef8b1826c9a6964698905b6adb44"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
