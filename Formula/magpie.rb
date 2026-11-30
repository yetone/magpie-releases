class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5222/magpie-cli-darwin-arm64"
      sha256 "b788b7cc1b61a0f966d0badf2ccad597c1a8b4dd2051ed316115fd545047cf5c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5222/magpie-cli-darwin-amd64"
      sha256 "d8f2c63808b50fe5e8105992d59aef2aa5ad0bbe5b1dbcb5cb7c9aa362cdbe9a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5222/magpie-cli-linux-arm64"
      sha256 "9a8748f710e0e859b21d3ec3340ac5f5861336406407741446dea0cf04d2fae8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5222/magpie-cli-linux-amd64"
      sha256 "5f9ed1dc99e6585d007b22981318634ac6f7df76308afe51a882bb6de61ca894"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
