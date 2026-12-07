class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5871/magpie-cli-darwin-arm64"
      sha256 "30f40d184444fd40b3122ad8c14552b180e0f1eea249a251de54fe078b17780b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5871/magpie-cli-darwin-amd64"
      sha256 "103461669e39a75493486f2b5a74412b88fe471a140e100b8da1020465b92e2f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5871/magpie-cli-linux-arm64"
      sha256 "29434f8cdda48c1199dc34328c7c7413803cb7754e3f465d3f5cc4f6b7924e0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5871/magpie-cli-linux-amd64"
      sha256 "28be14170e3f1ed9ee0dc7fdbcbec4245bc7d0158e02fdb5542a401964e6a701"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
