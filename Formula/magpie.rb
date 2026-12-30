class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8083/magpie-cli-darwin-arm64"
      sha256 "32896f314b97892721a4bf31419482055870a39592b1a4a5e5550d5baeceb78b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8083/magpie-cli-darwin-amd64"
      sha256 "9174ef9c5a1a58fc5d457dddac302c5f0f3ed8341ff530be68fd19f3e602ed72"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8083/magpie-cli-linux-arm64"
      sha256 "cde82180ac8d394114c7e8f0b961c8f9ccfe9b66f72e9f2829e996b62888da89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8083/magpie-cli-linux-amd64"
      sha256 "16fea5c3510354ad8dc83a0a5154cb8f34a460a64af6c0efd67d50cc9b81c611"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
