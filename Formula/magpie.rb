class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5389/magpie-cli-darwin-arm64"
      sha256 "5d35f9a6b35862d749d560dd1d4dd7568800a7c0dc8906c58d6e26747acfb48a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5389/magpie-cli-darwin-amd64"
      sha256 "39af30617286b84ef1b83feb96bbb459b93ef2cc6e7b17d8bfe90cf0f9a1f611"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5389/magpie-cli-linux-arm64"
      sha256 "6d67529bd39d4585a11fd0ff430626f4ab0eb2d754174039173dc15068c86713"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5389/magpie-cli-linux-amd64"
      sha256 "06691aacd9861c76d81d37fd8b491551cf5009e10829fe62818ec99b41d9c24c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
