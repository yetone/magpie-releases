class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6718/magpie-cli-darwin-arm64"
      sha256 "4a1fe982568b38a3bd25c704a03b13507b24119a8282f0160d58ccb84550d028"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6718/magpie-cli-darwin-amd64"
      sha256 "bfb591641673872f2b73d043c28b4cee8edc8bccc53d0cd7787a11917ee05f06"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6718/magpie-cli-linux-arm64"
      sha256 "588d24780ce0cc8915cbfc3b5f63c3cfc024d62bc4fc7f292a5693b1fcc6e8c5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6718/magpie-cli-linux-amd64"
      sha256 "b1ce2e9c4627304dec30593cb004d899a9d5f4672a50fd36b0cd0cf197fc3fa9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
