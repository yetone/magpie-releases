class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5477/magpie-cli-darwin-arm64"
      sha256 "1fbd2273d7ecc7ba16e934430421115214c31b1a73376876f79c57b12cba6d00"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5477/magpie-cli-darwin-amd64"
      sha256 "a1e2cb1131d96d609bf5ee06d4fde77adeb7564170f61e475ecdb4bd50697bda"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5477/magpie-cli-linux-arm64"
      sha256 "948bb5149054b8a2d08de63f58f9e245aeb6599a1e8b126c449312a4b64caf81"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5477/magpie-cli-linux-amd64"
      sha256 "7d2503302fcb55739d19b8f0256db6174c5532d166b7a7ab865bd49cf7bbd906"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
