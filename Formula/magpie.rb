class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5959/magpie-cli-darwin-arm64"
      sha256 "2a7b1cabf5df2f857ef2c6a8cc5cdd4f1891393371a9dc1b0647ae8be065418c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5959/magpie-cli-darwin-amd64"
      sha256 "6b290c675196a8bdc188a35c3460e10b49ce535dc2b8249d91b1ec699ef64d0d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5959/magpie-cli-linux-arm64"
      sha256 "c5907aa13e0fbce0ea3f7698572b697553a1281c55fef6875006b3aaa7649cfb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5959/magpie-cli-linux-amd64"
      sha256 "7a0b57d114f2dd251a413d571009a4a2810a179dfd926984cc866e2020a76bfc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
