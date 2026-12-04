class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5639/magpie-cli-darwin-arm64"
      sha256 "5840743d05d2abb2f662cb3cc749e1fbef936b53d87e0046dca8625a834d6208"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5639/magpie-cli-darwin-amd64"
      sha256 "bd3b3f69891d4a0c37ee46670f0e226cd7482cbe6ff380dfd7ef140fd273781b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5639/magpie-cli-linux-arm64"
      sha256 "850db4cb9e12675234a705f65595d6e32414511f88fa49cebf81f901b0a5a3ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5639/magpie-cli-linux-amd64"
      sha256 "a79f17e53dad22197329a0ae2b17f93230c1a978fd0ba0c1587f9ce6f364b20f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
