class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8078/magpie-cli-darwin-arm64"
      sha256 "e2ef956ab5770d4c46fbf81c9ead1212ffd9c1ed465590fc65b31a260c90d08a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8078/magpie-cli-darwin-amd64"
      sha256 "0a7c6ba7fbce7cd7ba0890e966b68ecef18f982cabcfd8d416fad36eb0eb1f05"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8078/magpie-cli-linux-arm64"
      sha256 "57ede51e38d55cdc2c53fa4c986620a05f05c82a1a769025e640760c536c4dde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8078/magpie-cli-linux-amd64"
      sha256 "14f292e0c97f457ca8539dbc2ec21670dfd224c6cec2d5398e8a22a8a06ba439"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
