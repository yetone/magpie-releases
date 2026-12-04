class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5621/magpie-cli-darwin-arm64"
      sha256 "feeea1ae90af35a1b6d268ad81044b6e62a9e70b8f8713d42e92e92f7fd0ffc4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5621/magpie-cli-darwin-amd64"
      sha256 "c24095f20d467da3b7867d07264f8ff0ea942e90f669b715d7efbad2c3c9fead"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5621/magpie-cli-linux-arm64"
      sha256 "c5f73a67e8e4d2378590c561624324a5f473275602352791d7a4acb5bc5daffa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5621/magpie-cli-linux-amd64"
      sha256 "80a5310ae073873ee1acdbdfdba8c26a6d341809e92e3c22a4cd63497e2e42b7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
